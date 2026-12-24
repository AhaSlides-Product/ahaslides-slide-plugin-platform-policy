# AhaSlides Slide Plugin Platform Policy

The canonical home of the **AhaSlides Slide Plugin Platform Policy** — the rules internal slide
developers follow to build, submit, review and publish slide types.

## The core above the standards

[`CORE.md`](./CORE.md) is the **AhaSlides Platform Policy**: the shared rules for every producer
on AhaSlides (profile, labels, proven content and Beta, content rules, automatic checks, reports and strikes). It sits
above the standards. `POLICY.md` is the standard for slide types; a library content standard is to
come. The core defines each shared term once; a standard may be stricter, never looser. Dave approved
it on 24 December 2026.

The public page at <https://ahaslides.com/platform-policy/> shows `CORE.md` sections 1 to 9, a public section 10 and the version history; update it with every approved change (the `public-page-sync` workflow flags a version mismatch).

## Two formats, one source

| Format | File | For |
| --- | --- | --- |
| **Agent-readable** | [`POLICY.md`](./POLICY.md) | Agents and tools — the canonical, parseable source of truth; carries the full detail. |
| **Human-readable** | [`index.html`](./index.html) | People — a styled, web-viewable page kept **concise**: only what every slide developer must know, plus an FAQ. |
| **Core (agent-readable)** | [`CORE.md`](./CORE.md) | Agents and tools: the shared rules for every producer, approved by Dave on 24 December 2026. Its human page comes with the follow-up. |
| **Live fields** | [`fields.html`](./fields.html) | Everyone — a page that fetches the Slide Lab catalogue on every load and lists each slide type field, its options and usage counts. Live URL: <https://ahaslides-product.github.io/ahaslides-slide-plugin-platform-policy/fields.html>. |

The web-viewable version is published for humans; the latest link lives in the Confluence article
for this policy. `POLICY.md` is canonical: the human page is a concise summary of it, so the two can
differ in depth (the human page trims learn-later detail and adds an FAQ). Keep both in step on the
essentials, and **refresh the FAQ in `index.html` whenever the policy changes.**

## Editions

- **Edition 1.0 — internal.** Applies to AhaSliders and trusted partners.
- A future edition will extend this to third-party developers with stricter clauses.

## Changing the policy

**Dave approves changes.** No change takes effect until Dave has approved it; Amber approves section 4, "Developer ownership after go-live", directly. See the
_Approval & change history_ section at the end of [`POLICY.md`](./POLICY.md); every approved change
adds a dated row and bumps the version.
