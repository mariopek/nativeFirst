#!/usr/bin/env bash
# Decide which LANE today's blog post belongs to.
#
# The blog runs three lanes (see CLAUDE.md → "Blog Topic Scope"):
#   apple     — iOS / Swift / SwiftUI / Apple SDKs craft posts
#   ai        — AI industry + practice: Anthropic, OpenAI, Google, AWS, agents, tooling
#   spotlight — a post about one of our own apps, roughly every 2 weeks
#
# A post's FIRST tag declares its lane. This script reads the published posts,
# counts the recent mix, works out how long it's been since the last app
# spotlight, and prints a recommendation. No network, never hangs, read-only.
#
# To pick the app for the NEXT spotlight by hand, put its name in
# scripts/blog-spotlight-next.txt. The override expires by itself: once a
# spotlight post featuring that app is published, the file is ignored and the
# normal "least recently covered" rotation takes over again.
set -uo pipefail
cd "$(dirname "$0")/.." || exit 1

python3 - <<'PY'
import glob, re, datetime, collections

APPLE = {'ios development','swift','swiftui','apple','xcode','ios 26','ios 27',
         'xcode 26','swift testing','swift concurrency','swift evolution','uikit',
         'swiftpm','wwdc 2026','liquid glass','app store','foundation models',
         'apple intelligence','performance','debugging','tdd'}
AI = {'ai','claude','anthropic','openai','google ai','gemini','aws','llm',
      'ai industry','ai coding tools','claude code','agents','mcp','machine learning',
      'cursor','vibe coding','open source ai'}
SPOT = {'app spotlight'}

APPS = ['ThinkBud', 'PromptKit', 'Invoize']  # RoleBud retired 2026-12-09

posts = []
for p in sorted(glob.glob('src/content/blog/*.mdx')):
    try:
        head = open(p, encoding='utf-8', errors='replace').read(4000)
    except Exception:
        continue
    d = re.search(r'^pubDate:\s*["\']?(\d{4}-\d{2}-\d{2})', head, re.M)
    t = re.search(r'^tags:\s*\[(.*?)\]', head, re.M | re.S)
    ti = re.search(r'^title:\s*["\']?(.*?)["\']?\s*$', head, re.M)
    if not d:
        continue
    tags = []
    if t:
        tags = [x.strip().strip('"\'' ).lower() for x in t.group(1).split(',') if x.strip()]
    posts.append({'date': d.group(1), 'tags': tags, 'slug': p.split('/')[-1][:-4],
                  'title': (ti.group(1) if ti else '')})

posts.sort(key=lambda x: x['date'])

def lane(post):
    first = post['tags'][0] if post['tags'] else ''
    allt = set(post['tags'])
    if first in SPOT or allt & SPOT:
        return 'spotlight'
    if first in AI:
        return 'ai'
    if first in APPLE:
        return 'apple'
    if allt & AI:
        return 'ai'
    return 'apple'

today = datetime.date.today()
print('=== TOPIC PLAN for %s ===' % today)
print('  published posts: %d' % len(posts))

recent = posts[-14:]
mix = collections.Counter(lane(p) for p in recent)
print('\n  last %d posts by lane:  apple=%d  ai=%d  spotlight=%d'
      % (len(recent), mix['apple'], mix['ai'], mix['spotlight']))
print('  recent order (newest last):')
for p in posts[-8:]:
    print('    %s  [%-9s] %s' % (p['date'], lane(p), p['title'][:68]))

# --- app spotlight cadence ---------------------------------------------------
spots = [p for p in posts if lane(p) == 'spotlight']
last_spot = spots[-1] if spots else None
if last_spot:
    try:
        days = (today - datetime.date.fromisoformat(last_spot['date'])).days
    except Exception:
        days = 999
    print('\n  last app spotlight: %s (%d days ago) — %s'
          % (last_spot['date'], days, last_spot['title'][:60]))
else:
    days = 999
    print('\n  last app spotlight: NONE EVER')

# which app is least recently featured
last_seen = {}
for p in posts:
    blob = (p['title'] + ' ' + ' '.join(p['tags'])).lower()
    for a in APPS:
        if a.lower() in blob:
            last_seen[a] = p['date']
order = sorted(APPS, key=lambda a: last_seen.get(a, '0000-00-00'))
print('  app last featured: ' + ', '.join(
    '%s=%s' % (a, last_seen.get(a, 'never')) for a in APPS))

# A manual override for the NEXT spotlight only. It expires on its own: once the
# most recent spotlight post features that app, the file stops counting.
pick, override = order[0], None
try:
    raw = open('scripts/blog-spotlight-next.txt', encoding='utf-8').read()
    want = raw.split('#')[0].strip()
    match = next((a for a in APPS if a.lower() == want.lower()), None)
    if match:
        spent = bool(last_spot and match.lower() in
                     (last_spot['title'] + ' ' + ' '.join(last_spot['tags'])).lower())
        if spent:
            print('  override: %s — already used (last spotlight featured it), ignoring' % match)
        else:
            pick, override = match, match
            print('  override: scripts/blog-spotlight-next.txt pins the next spotlight to %s' % match)
    elif want:
        print('  override: "%s" in scripts/blog-spotlight-next.txt is not a known app — ignoring' % want)
except FileNotFoundError:
    pass
except Exception as e:
    print('  override: could not read scripts/blog-spotlight-next.txt (%s) — ignoring' % e)

print('\n  ---------------------------------------------------------------')
if days >= 14:
    print('  >>> TODAY IS AN APP SPOTLIGHT DAY (%s).' %
          ('%d days since the last one' % days if days != 999 else 'there has never been one'))
    print('  >>> Feature: %s  (%s)' % (
        pick, 'pinned by scripts/blog-spotlight-next.txt' if override
        else 'least recently covered'))
    print('  >>> First tag MUST be "App Spotlight". See CLAUDE.md.')
else:
    nxt = 14 - days
    if mix['ai'] < mix['apple']:
        rec = 'ai'
    elif mix['apple'] < mix['ai']:
        rec = 'apple'
    else:
        rec = 'ai' if lane(posts[-1]) == 'apple' else 'apple'
    print('  >>> LANE FOR TODAY: %s  (the mix is short on it)' % rec.upper())
    print('  >>> Next app spotlight due in %d day(s).' % nxt)
    print('  >>> First tag must declare the lane (see CLAUDE.md).')
print('  ---------------------------------------------------------------')
PY
