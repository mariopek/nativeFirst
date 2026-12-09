# NativeFirst Project Guidelines

## Blog Topic Scope

The blog is not an iOS-only blog. It runs **three lanes**, and the daily post
belongs to exactly one of them. Run `scripts/blog-topic-plan.sh` before picking
a topic — it reads the published posts and tells you which lane is due today.

**A post's FIRST tag declares its lane.** That's how the cadence is tracked, so
get it right.

### Lane 1 — Apple craft (~45% of posts)
iOS, Swift, SwiftUI, Xcode, Apple SDKs and betas, WWDC, Swift Evolution,
performance, testing, debugging. The bread and butter: a real problem, a real
fix, code you can paste. First tag: `iOS Development`, `Swift`, `SwiftUI`,
`Apple`, `Xcode`, or similar.

### Lane 2 — AI, for real (~45% of posts)
Anything genuinely interesting happening in AI, whether or not it touches iOS:

- **Anthropic** — Claude model releases, the API, Claude Code, agent SDKs, MCP,
  pricing and limits, published research worth reading.
- **OpenAI, Google, AWS, Meta, Mistral, the open-weight crowd** — model
  launches, benchmarks that actually mean something, developer platforms
  (Bedrock, Vertex, Azure AI), the quiet API changes nobody announces loudly.
- **Agents and tooling** — MCP servers, coding agents, evals, prompt and context
  engineering, RAG when it's warranted, local models on Apple silicon.
- **The industry itself** — pricing wars, capability jumps, what a deal or an
  acquisition means for people who ship software, licensing and open-weights
  fights, the gap between the demo and Tuesday morning.

First tag: `AI`, `Anthropic`, `Claude`, `OpenAI`, `Google AI`, `AWS`, `LLM`,
`AI Industry`, `AI Coding Tools`, `Agents`, `MCP`.

Rules for this lane:
- **There has to be a "so what" for someone who builds software.** A model got
  released — fine, but what changes in your work on Monday? That's the post.
- An iOS angle is welcome, not required. A post purely about Claude's context
  window, AWS Bedrock pricing, or how an agent loop actually fails is on-brand.
- Test claims where you can. If you can't, say "on paper" instead of pretending
  you benchmarked it. Honest beats impressive.
- Skip the horse-race gossip with no substance, the doom essays, the
  "AI will replace us all" takes, and anything resembling investment advice.
  No leaderboard screenshots passed off as analysis.

### Lane 3 — App spotlight (one post every ~2 weeks)
Roughly every 14 days, write about one of our own apps: **ThinkBud** (study app,
iOS/iPadOS/macOS → `/apps/thinkbud`), **PromptKit** (AI prompt manager, iOS →
`/apps/promptkit`), **Invoize** (invoices & estimates, iPhone/iPad/Mac →
`/apps/invoize`; free web tools at `/tools/payment-qr/` and `/tools/pausal-kalkulator/`).
Renovise has no page — don't link it. **RoleBud is retired from the site** (removed
from every app list on 2026-12-09): no spotlights, no casual mentions, no new links
to `/apps/rolebud`.

`scripts/blog-topic-plan.sh` tells you when one is due and which app to feature:
it honors `scripts/blog-spotlight-next.txt` when an app is pinned there, and
otherwise rotates to the least recently covered one. Take whichever it names.
The pin expires by itself once that app's spotlight is published. First tag:
`App Spotlight`. Second tag: the app's name.

How to write one so it doesn't read like an ad:
- **Lead with the problem, not the app.** The reader's problem. The app shows up
  as the thing that solved it, two or three paragraphs in.
- **It's a build story, not a feature list.** One real feature, why it exists,
  what shipping it taught you, what you got wrong first. A screenshot beats a
  bullet list every time.
- Be upfront that it's ours. "I built this" is honest and disarming; pretending
  to be a neutral reviewer is not.
- Technical substance stays. These readers are developers — tell them how the
  FSRS scheduling works, how the ATS scoring is weighted, why the invoice PDF
  renderer got rewritten. That's the interesting part.
- **One call to action, at the end, one line.** No banners, no "limited time",
  no three CTAs. A link to the app page and an App Store link is plenty.
- 900–1,400 words. Same voice as every other post — relaxed, first person, dry.
- **At most one of these every two weeks.** If the plan script says it isn't due,
  it isn't due.

### Casual app mentions (any lane)
Roughly once a week, a normal post may mention one of the apps in passing when
it genuinely fits the topic — one sentence, one link, no detour. Don't force it,
and never in consecutive posts.

## Blog Writing Style

When writing blog posts for NativeFirst, follow these tone and style rules:

### Voice & Tone
- **Conversational and relaxed.** Write like you are talking to a smart friend over coffee, not presenting at a conference. Avoid corporate stiffness.
- **Slightly humorous.** Sprinkle in dry humor, light sarcasm, and self-aware jokes. Never forced, never cringe. If a joke does not land naturally, skip it.
- **Human and honest.** Admit mistakes, show frustration, share genuine excitement. Readers should feel a real person behind the words, not a marketing department.
- **Confident but not arrogant.** Have strong opinions, back them up, but stay approachable. "This is what I found" beats "This is the absolute truth."

### Writing Rules
- Use first person singular ("I tested", "I found", "I was on the tram when...").
- Short sentences are your friend. Mix them with longer ones for rhythm.
- Start paragraphs with punchy lines. Do not bury the point.
- Swear sparingly if it fits the moment. One well-placed "damn" beats ten exclamation marks.
- Use real anecdotes and stories. "Last Tuesday, I was debugging at 2 AM and..." is always better than "Developers often encounter..."
- Avoid buzzwords and marketing speak. Never say "leverage", "synergy", "ecosystem" (unless making fun of it), "cutting-edge", or "revolutionize" without earning it.
- Make technical content accessible. Explain like the reader is smart but might not know this specific thing.
- Use analogies from everyday life to explain complex concepts.
- End sections with a clear takeaway or a thought-provoking line, not a summary paragraph that repeats what you just said.

### Structure
- Hook the reader in the first two sentences. No throat-clearing intros.
- Use `---` dividers between major sections.
- Keep paragraphs short (2-4 sentences max).
- Use bold for key phrases and emphasis, not for decoration.
- Code examples should be real and runnable, not pseudocode.
- Images should illustrate concepts, not just decorate the page.

### What NOT to Do
- Do not write like a press release.
- Do not hedge every statement with "in my opinion" or "arguably". Just say it.
- Do not use emojis in body text (section headers are fine sparingly).
- Do not write clickbait titles. Be direct and descriptive.
- Do not pad content. If a point is made in one paragraph, do not restate it in three more.
- Never start a blog post with "In today's fast-paced world..." or anything that sounds like a high school essay.

### Language
- Blog posts are written in **English**.
- Use American English spelling (color, not colour).
- Contractions are fine and encouraged (don't, won't, it's) — they sound more natural.

## Technical Stack

- **Framework:** Astro with MDX
- **Styling:** Tailwind CSS
- **Deployment:** Cloudflare Pages
- **Blog images:** SVG format, stored in `/public/images/blog/`
- **Blog posts:** MDX files in `/src/content/blog/`
- **Blog frontmatter:** title, description, pubDate, tags, author ("Mario"), coverImage, coverImageAlt
- **Tags must never contain `/`.** A slash breaks the `/blog/tag/[tag]` route and fails the whole
  build. Write `"Async Await"`, not `"async/await"`.
- **Blog helper scripts:** `scripts/blog-topic-plan.sh` (which lane is due today),
  `scripts/blog-research.sh` (trending topics, Apple + AI sources), `scripts/blog-cover.sh`,
  `scripts/blog-preflight.sh`, `scripts/blog-publish.sh`, `scripts/blog-from-queue.sh`.
