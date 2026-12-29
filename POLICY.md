# AhaSlides slide plugin platform policy

- **Edition:** 1.0 (internal)
- **Version:** 1.34
- **Applies to:** Internal slide developers: AhaSliders and trusted partners
- **Last updated:** 29 December 2026
- **Approver of changes:** Dave (Amber for "Developer ownership after go-live" in section 4)

> This is the canonical, agent-readable source of the policy. The human-readable,
> web-viewable version is generated from it. See the Approval & change history at the end.

## 1. Who this is for

This first edition covers **internal slide developers** only: AhaSliders and trusted partners we
have invited. You are welcome, and encouraged, to build, publish and improve slide types. These
rules set a shared quality bar that the fleet checks for you, with no wait for a human review (one exception, section 4), not a gate to argue with.

A future edition will open the platform to third-party developers, building on this one with
stricter, more explicit clauses. Design your slide type as if that scrutiny is coming.

## 2. What you submit

The live list of every field, its options and current usage is at <https://ahaslides-product.github.io/ahaslides-slide-plugin-platform-policy/fields.html>.

Every submission is more than the implementation. It must include:

- **Slide type name**: what the slide type is called. *Mandatory.*
- **The implementation**: the working slide type.
- **Subheading**: the one-line summary.
- **Long description**: spelling out its **use cases** and **instructions**.
- **Preview GIF**: showing it in action.
- **Format**: one or two, chosen from: Quiz, Game, Audience input, Content. A slide type can belong
 to two formats; picking both lists it in each matching format's section of the presenter's picker.
 At most 2 Formats (section 7.5). A slide type with the **Quiz** Format must have Leaderboard
 points Yes and award points by default (section 5, "Quiz slide types award leaderboard points"); a
 slide type with both Quiz and Game is still a Quiz. Game, Audience input and Content carry no such rule.
- **Purpose**: one to three, chosen from: Icebreaker, Knowledge check, Opinions & feedback,
 Brainstorm & collaborate, Decision making, Fun & energiser, Team building, Reflection & wellbeing,
 Present content, Random pick (lucky draws, raffles, random teams or mission assignment).
- **Audience size**: one or more, chosen from: Small (1-9), Medium (10-39), Large (40-199),
 Huge (200+).
- **Setting**: one or more, chosen from: Classroom, Workplace, Events, Casual.
- **UI style**: *required*, exactly one of: Standard or Immersive. It covers the Presenting view
 (Canvas), the Audience view, the Self-paced View and the Report View; it cannot be both. Immersive is
 only for games and simulation activities where immersion is an important part of the UX. See
 section 6 for what each style means.
- **Leaderboard points**: *required*, Yes or No: does the slide type add points to the
 presentation's leaderboard (as Pick answer does)? A game that keeps its own internal score but does
 not add it to the leaderboard is No. Yes is recorded as the `Scored` search keyword or the
 `enableLeaderboardScoring` opt-in (section 5). What the slide
 type scores must match it (section 5, "Scoring matches Leaderboard points"). A Quiz-format slide
 type must be Yes; for every other Format, Yes or No is the developer's choice.
- **Season** (*optional*): at most one, chosen from the platform's season calendar: Halloween,
  Christmas, Lunar New Year, Valentine's Day, Easter. Calendar events only, never hemisphere seasons
  such as summer or winter. Leave it empty unless the slide type is built for that event. See section 7.5.
- **Search keywords (tags)**: chosen from the platform's tag list. They are never shown to users;
 they only help people find your slide type when searching.
- **3 to 5 screenshots** (*optional*)
- **Templates** demonstrating use cases (*optional at submission*). AhaSlides creates the sample
 presentations when it is first published, or on approval if it has no publish step (see section 4,
 "Sample presentations").
- **Self-paced View** (*required for every new Gen4 slide type*): part of the implementation and
 checked with it. See "The Self-paced View" below.

Format, Purpose, Audience size, Setting, UI style, Leaderboard points and Season are each stored as an
explicit value, not free text: pick only from the option list above. More options may be added to each list later.

### The Self-paced View (required)

A slide type has five views: the **Settings view** (the editing view), the **Presenting view** (Canvas,
the big screen), the **Audience view** (the participant view), the **Self-paced View** and the
**Report View** (the slide's results in the presentation report). The Self-paced View is
**one responsive, embeddable screen** that merges what the Canvas and Audience views do, so a learner
on their own can answer, see the result and move on, with no presenter and no big screen. "Gen4" means
a slide type built on the slide-type marketplace platform (feature flag `slideTypeMarketGen4-<Name>`).

- **Required for new slide types.** Since 21 October 2026, every new Gen4 slide type ships a
 Self-paced View. A submission without a working one is incomplete and does not pass the fleet's checks.
- **Existing slide types.** A slide type that is already live without one is not removed or
 re-checked because of this rule: in a self-paced presentation it keeps using its Audience view.
 Adding a Self-paced View to it later is a change, checked as usual (section 4).
- **Declaring it.** The slide type's manifest carries a `selfPacedUrl` field pointing to the view
 (`/self-paced-view.html` on the slide type's page). The platform's scaffold, starter and checks
 create and verify it.
- **Where it is used.** When the presentation setting "Audience (self-paced)" is on, the Audience app
 loads the Self-paced View **in place of** the Audience view. In every other presentation, and for a
 slide type without a Self-paced View, the Audience view is used as before. The view runs inside the
 Audience app; a public embed page is not offered.
- **It is an addition, never a replacement.** The Self-paced View does not remove or relax anything
 for the other views: the Canvas and Audience views must still work exactly as today in live
 presentations, and every rule in sections 5 and 6 still applies to them.
- **Same content, same settings.** It reads the same slide content and settings as the other views,
 honours every host setting the Audience view honours (for example hidden results, closed
 submission, time limit, multiple submissions) and uses the same answer storage, so in a self-paced
 presentation an answer given in one view is restored in the other. A replay is a separate attempt
 whose answers are stored apart from the live session's (decision 1 below), so the view reads its
 answers through the SDK, never at a fixed presentation version. Any setting only it uses lives in
 the Settings view.
- **One merged design, not a stack.** The Canvas and the participant's input become one screen
 designed for the slide type's own mechanic, as if the projector were a touch screen in the learner's
 hand. It is not the Canvas above the Audience view, and not one layout reused for every slide type.
- **Navigation.** The host provides the learner's Next / Back bar; the view never draws its own copy.
 To move on from inside the content (for example a "Continue" after the result) it uses the SDK
 navigation contract: `xprops.audienceNextSlide()`, `xprops.audiencePrevSlide()` and the position
 `xprops.audienceSlideNavigation` (`enabled`, `index`, `total`, `canGoBack`, `canGoNext`). Both
 functions behave exactly like the host bar, including its refusals, and report whether the learner
 moved. The view never moves a learner who has not acted.
- **No presenter.** A step that needs a presenter never leaves the learner stuck. The result is shown
 after the learner's own answer (or when the slide closes, or the time runs out), never on a
 presenter's Reveal.
- **Quiz slide types.** A scored quiz has one of three modes. **A, plain** (not a quiz): the view is
 the whole slide at full width. **B, host quiz** (the default for a quiz): the host runs the lobby,
 rules, countdown, timer and points, and the view is the question body shown at question and result,
 in the usual narrow audience column. **C, own quiz** (setting `audienceQuizSelfPaced`): the view runs
 every quiz screen itself (rules, countdown, timer, result with points) at full width. A view is built
 for exactly one mode.
- **Same rules as the Audience view.** The design system, theme and deck font, contrast, touch
 targets, localisation, accessibility and the SDK answer rules that apply to the Audience view apply
 to the Self-paced View.
- **Building it.** Engineering detail (the file layout, the init, the modes and the checks) is in the
 platform's `slide-type-self-paced-view` guidance, not in this policy.
- **Later, not yet a rule.** Slide types that have *only* a Self-paced View (no Canvas or Audience
 view), hidden from the Slide Type selector and used in courses and AhaSlides Games, are planned. They
 are not accepted yet; this policy will be updated before they are.

#### Self-paced View decisions

Settled by what has shipped: the manifest field and file (`selfPacedUrl`, `/self-paced-view.html`),
how presenter-driven steps work with no presenter (the learner's own answer reveals), the SDK contract
(host navigation bar and the `xprops` above) and where it runs (the Audience app in self-paced
presentations). The three replay decisions, listed as open until version 1.25, are now settled by
what has shipped too. The fields are in the [SDK documentation](https://github.com/AhaSlides-Product/aha-slide-plugin/blob/staging/packages/standalone/DOCS.md).

1. **Replay and attempt storage (shipped).** Each replay (a Retake, or a play inside a course) is
 its own attempt with its own id. Its answers are stored apart from the live session's, under
 presentation version 0 and labelled with the attempt. The SDK reads return the current attempt's
 answers, and a new attempt starts without the last attempt's state saved on the device.
2. **Which attempt counts (shipped).** The self-paced leaderboard counts each learner's
 highest-scoring attempt, or their latest attempt when the presentation is set to count the last
 one. The self-paced report export lists every attempt: each learner's number of tries and
 first-try accuracy, and each answer with who sent it and whether it was a Retake or an
 assignment. How the PDF export shows several attempts is still open.
3. **Replay cap (shipped: none).** A presenter turns Retake on or off for a presentation, but cannot
 cap or lock the number of replays; the platform only limits how fast a learner starts new
 attempts. A slide type needs no cap handling. A cap, if one is added, is a product decision, and
 this policy will be updated before it ships.

## 3. How you submit

There are two ways to submit a slide type:

- **Via Agent Fleet**: in the slide-types channel, ask the AhaSlides agent to submit your slide
 type; it gathers the submission package and files it for you.
- **Via the web interface**: sign in to the developer portal, Slide Lab, at
 `slide-lab.ahaslides.io/developer` with your `@ahaslides.com` Google account and use **Submit new
 slide type**. The form is self-explanatory (and may change).

**A slide type that has gone live is resubmitted from its original thread.** Slide Lab refuses a
resubmit of a launched slide type from a different Slack thread, so its history stays in one place.

**A feedback round never goes live.** A submission marked as not final gets the fleet's checks and
notes, then closes as not passed whatever the result. Submit as final when you want it to go live.

### The two submission types

Whichever method you use, you choose a submission type:

- **Hosted page** (the default, a Gen4 slide type): pick this if the slide type lives on a page
 built on the slide platform. Give its page ID; Slide Lab fills in the rest from its catalogue
 entry and takes a snapshot of the page's files when you submit (assets such as audio, images, fonts
 and video are recorded by size and hash, every other file is copied). The checks approve that
 snapshot. The page carries every view, including the Self-paced View (`self-paced-view.html`;
 required for a new Gen4 slide type, see section 2).
- **First-party (reference)**: pick this if you built it **inside** the AhaSlides repo. Instead of
 a page you link its live implementation, and a **Pick from the repo** dropdown can auto-fill
 the fields. It goes live via its repo PR merge. Approval here is the fleet's checks passing (section 4).

The difference is only in *how the implementation reaches us*: a snapshot of a hosted page, or a
reference to a live in-repo build. The submission package in section 2 is required either way.
Uploading bundle files is no longer offered.

### Your public Profile page (required)

**Every slide type developer must have a public AhaSlides Profile page.** Users see who built each
slide type, and the page is how they find you. The rule takes effect when version 1.29 of this policy
is signed off.

- **What counts as public**: a Profile page on the AhaSlides account that owns the slide type, with
 its **name**, **headline** and **short bio** filled, and its visibility set to **Everyone** (listed
 in the Library and searchable). "Anyone with the link" and "Only me" do not count.
- **Where to create it**: in the Presenter app, **Profile > Public profile**.
- **Checked at submit**: Slide Lab refuses **Submit for review** (a new slide type or an update)
 until the owning account has such a profile, and links to where to create it.
- **Approval puts the page live**: the submit and publish checks test the profile's settings (name,
 headline and short bio filled, visibility Everyone), not whether the page is live yet. Approving a
 slide type adds a **developer** role to the owner's
 profile, which makes the page live. There is no separate profile review.
- **Checked again at publish**: a profile hidden, set to anything but Everyone, or removed since
 submit blocks publishing the slide type and its updates until it is public again.
- **Slide types already live**: developers whose slide types are live when the rule takes effect get
 **30 days** to make their profile public. The submit and publish checks above do not apply to them
 during those 30 days; after that, their updates are refused until they do. Their
 live slide types **stay up**: no slide type is unpublished for this rule.
- **Slide types AhaSlides builds**: they sit under **one AhaSlides team profile**, which meets the
 same rule. It is not an exemption.
- **Where it shows**: the slide type's page in the Library and the slide picker show
 `By <developer name>`, linking to the developer's profile (section 4, "How slide types are labelled
 in the picker").

## 4. Approval and going live

There is **no required human QA or UI / UX review** of a submission, with one exception: a Gen 4
slide type that replaces a Gen 1 slide type (see below). The same process applies to **new slide
types and to changes** to an existing one. Adding a Self-paced View to a slide type that is already
live is a change: it goes through the same fleet checks, which test the new view (sections 5 and 6) as
well as the views that already exist.

**Submit any time.** There is no weekly review rhythm and no reviewer queue to wait for.

**Standards owners can still vote.** Lily and Amber (QA) and Lan (UI / UX) can vote on any round in
Slide Lab. A QA vote in the round decides the QA result in place of the fleet QA check's verdict, and
a UI / UX change request sends the round back as not passed, with its notes.

**A submission is approved when the fleet's checks pass:**

- **The fleet QA check**: edge cases (the happy-path test and the edge-case checks), keyboard-only
 use and accessibility, plus the fleet-owned guarantees in section 5 (Report / Export, Slides Agent
 create and edit, SDK compliance, and correct real-time and persistent data). It applies the QA
 standard (section 5) and rejects only a broken function (see "When the fleet QA check runs, and what it can reject").
- **The fleet copy check** (section 7.7). It applies the marketing standard (section 7).
- **The scoring check**: part of the fleet QA check. The fleet runs the slide type's answer handler
 on sample answers and checks that the result matches its Leaderboard points field (section 5,
 "Scoring matches Leaderboard points").
- **The Quiz points rule**: Slide Lab refuses a submit or resubmit of a slide type with the Quiz Format
 whose Leaderboard points field is No, naming the rule. The fleet QA check also
 adds a fresh slide of the type with default settings and answers it correctly: if that answer awards
 no leaderboard points, it is a broken function and the submission is not passed (section 5, "Quiz
 slide types award leaderboard points").

The fleet also applies the UI / UX standard (section 6) in these checks, as advice, and it is the
fleet's job to make sure every standard is met before a slide type goes live.

**Slide Lab also refuses a render-blocking stylesheet.** Like the Quiz points rule, this refusal
comes before any check runs: a submit or resubmit of a hosted page whose entry HTML loads a stylesheet
from another origin in its `<head>` (a `<link rel="stylesheet">` or a CSS `@import`) is refused,
naming each file and line; load the web font in the background instead. The design-system tokens on
the AhaSlides assets CDN are the one origin allowed. The same check runs again at publish.

**The answer is one of:**

- **Pass**: approved. A **hosted page** is published automatically: Slide Lab publishes the
 approved version, a first version or an update, with no person pressing Publish, and the live
 version keeps serving until the new one is published. Every publish precondition still applies
 (for example the stylesheet check above and, for a slide type that replaces a Gen 3 one, the
 Examples check below). If one refuses, nothing is published, you are told why, and the version
 waits on Slide Lab's Publish tab for a reviewer; a failure on Slide Lab's own side is retried for up
 to 24 hours. A **first-party (reference)** slide type goes live via its repo PR merge, and a slide
 type that has been taken down or unpublished, or an update of one, is never published automatically:
 republishing it stays with a person.
- **Not passed**: always with comments naming the **broken function** (or, for the copy check, the
 failing rule and its subsection, section 7.7), **why** it fails and **what to change**. Fix it and resubmit.
- **Held**: nothing for you to fix; a fleet-owned guarantee (section 5) fails. The slide type goes
 live once the fleet makes it work, and it is never charged to you as not passed.

- **Fixes are yours to make.** The fleet will not fix the issues for you. The one exception is
 marketing copy: the fleet fixes any copy that fails section 7 itself where it can, and notes the
 change (section 7.7). The other is a live Quiz slide type that breaks "Quiz slide types award
 leaderboard points" (section 5): the fleet brings it into line itself and tells the owner.
- **A rejection never triggers changes nobody asked for.** A not-passed result goes back to you with
 its notes and nothing else happens: no agent edits, rebuilds or resubmits your slide type in response
 unless you ask it to. The fleet-owned guarantees (section 5) are the one exception: making those work
 is the fleet's job.
- **Track your submission.** Check your submission's status and the fleet's feedback any time in the
 developer portal at `slide-lab.ahaslides.io/developer`.

### When the fleet QA check runs, and what it can reject

- **Only on a submit or resubmit.** The fleet QA check runs when a slide type is submitted or
 resubmitted to Slide Lab, and at no other time. Building, editing or discussing a slide type, in
 Slack or anywhere else, never starts a QA check.
- **Only a broken function rejects.** A submission is not passed only when something does not work:
 an edge case that breaks it, or a control that cannot be reached or operated by keyboard. A failing
 fleet-owned guarantee (section 5) also holds go-live until the fleet makes it work, but it is never
 charged to you as a not-passed result. Design-system, layout, style and taste findings
 (section 6) are **advice**: they are written in the check's notes for you to consider, and never
 reject a submission on their own.
- **Unchanged files cannot gain new rejections.** On a resubmission the check re-tests what the last
 checked round rejected, plus the files that changed since that round. A file unchanged since then
 cannot be rejected for something the earlier round did not raise; a new finding there is advice.
 The Quiz points test (section 5, "Quiz slide types award leaderboard points") is the exception: it
 runs on every round, and a Quiz-format slide type that awards no points by default is not passed even
 when its files are unchanged.
- **A suspected platform bug is re-tested without the slide type first.** When a failure might come
 from AhaSlides itself (the host app, the report view, the SDK or the test set-up) rather than the
 slide type, the fleet reproduces it without the slide type, for example with a native slide type in
 the same place. If it happens there too, it is a platform bug: it goes to the platform owners and is
 never charged to the developer.

### A Gen 4 slide type that migrates an earlier one

A Gen 4 slide type that migrates (replaces) an earlier-generation slide type gets the fleet QA check
and the fleet copy check (section 7.7) like any other submission.

- **Replacing a Gen 1 slide type: human QA vote.** A fleet QA pass is not enough on its own: the
  round also waits for a **QA vote** by a QA standard owner (Lily or Amber) before it is approved.
  The QA standard (section 5) and the UI / UX standard (section 6) describe what they check.
- **Replacing a Gen 3 slide type**: approved on the fleet's checks alone, like any other submission.
- **Examples carry across.** The slide picker shows a slide type's Examples only from its own
  manifest, so a slide type that replaces a Gen 3 one must carry at least as many Examples (template
  links, each with a screenshot) as the Gen 3 entry has. Slide Lab refuses to publish it until it does,
  unless the update moves to a new page (see "Sample presentations"). The fleet checks the same at
  submit and resubmit, and holds the submission when they are missing.

### Sample presentations

When a new slide type is first published, or on approval if it has no publish step, AhaSlides
**automatically creates sample presentations** until it has **5**, each showing a **different use
case**, and saves them as the slide type's samples. You do not need to make them. Samples **do not hold
go-live**: an approved slide type goes live without waiting for them.

- Each sample is a real AhaSlides presentation that uses the slide type.
- Each of the 5 samples shows a genuinely different way of using the slide type, not a variation on
 one.
- You can save your own at any time, any number from 1, each shared via an AhaSlides **share link** and
 each showing a different use case. Name the use case each one shows. AhaSlides keeps yours and creates
 only the missing ones.
- Saving samples never publishes or unpublishes the slide type.
- A live slide type with a publish step gets any missing samples when an update is published. If the
 update moves to a new page, AhaSlides instead rebuilds the samples there and replaces any you saved,
 because they show the old build. Other live slide types are not affected.
- Saved samples carry over when you resubmit on the same page; you only change them if you want to.

### Standards owners and take-down

The QA standard, the UI / UX standard and the marketing standard stay published (sections 5, 6 and 7).
**Lan, Lily, Amber and Trent keep the right to take down (unpublish) or change any slide type at any
time** so that it meets the UI / UX, QA and Marketing standards. The developer is always told why.
A confirmed bug left with no fix or dated plan for 10 working days, or a dated plan more than 5
working days overdue with no fix, flags the slide type for take-down (see "Developer ownership after
go-live"); a standards owner decides, never an automatic rule.

### How slide types are labelled in the picker

The Slide Picker shows who built each slide type and whether it has proven itself with users.

- **AhaSlides Official**: slide types **submitted** by a Core team developer (**Lan, Amber or Lily**),
 and AhaSlides' own native slide types. The badge follows who submitted the slide type, not the
 developer name it shows. They show a **filled, solid-pink check seal** in the design system's Official
 colour, and an "Official" tooltip.
- **Verified developer**: slide types submitted by every other developer show a **solid-pink check
 seal in outline** (full colour, not faded) and a "Verified developer" tooltip.
- **Where the badge shows**: only next to the **developer name**, never next to the slide type's name
 or tile in the picker.
- **Developer name of a Gen 4 rebuild**: a Gen 4 slide type that rebuilds a Gen 1 one keeps the
 developer name it was submitted with. It is not forced to "AhaSlides".
- **Beta badge**: shown on slide types that are not Official until they prove themselves with users.
 Official slide types are never Beta. The Beta badge on a slide type **clears** when it has **100 or
 more hosts** AND either **80% or more positive ratings from at least 20 votes**, OR a **hosting rate
 at or above the median**. It **returns** if positive ratings fall **below 60%** (from at least 20
 votes). The state is recomputed automatically, with the ratings. Lan, Lily, Amber and Trent can force
 the Beta badge on or off for any slide type.
- **No "New" badge.** The New badge is dropped from the picker.
- **Developer profile link**: the slide picker and the slide type's Library page show
 `By <developer name>`, linking to the developer's public Profile page (section 3, "Your public
 Profile page"). Slide types AhaSlides builds link to the AhaSlides team profile.

### Developer ownership after go-live

Every live slide type has a developer who owns it. Its customers hear back from that developer, and
its problems are fixed by them.

**How feedback reaches you.** Each slide type has one thread in `#slide-developer-feedback`, and you
are tagged once at the top. Into it go:

- **Slide picker and community comments.** Respond within **1 working day**. Answer with **Reply**
  on the customer's comment on the community, not a new post, or the customer gets no notice. A
  rating with text and a bug report not yet confirmed as yours count as comments.
- **Likes and dislikes.** Untagged, nothing to do per vote. Dislikes from **3 different people within
  7 days** open an issue for you: respond within **1 working day**.
- **Requests from `#customer-requests`.** Decide yes, no or later, with a reason, within **3 working
  days**. Starting to build it counts.
- **Bugs from `#customer-issues` traced to your slide type.** Respond within **1 working day**, then
  fix it within **5 working days** or post a dated plan.

**When a clock runs.** A clock runs when **you personally are @-tagged** on that item. An item that
arrives untagged is given, by the fleet's daily run, to the one developer tagged at the top of its
thread, and its clock starts from that run. A team tag, or no developer tagged at the top, starts no
clock. Only your own reply counts: an answer from support, product or a bot does not stop your clock.

**Reminders.** You get a reminder in your thread on the day a deadline falls due, and one more on the
next working day if it was missed. There is at most one reminder post per thread per day.

**What is yours.** A bug is yours when the error and the Slide Lab preview point to your slide type,
your own new version fixes it, or you confirm it. Otherwise it is **"likely slide, unconfirmed"**:
you reply only, with no penalty. SDK, app and network problems are never yours. Best practice:
announce the fix to the customer yourself, with **Reply** on their comment.

**Disputes.** Disagree with a label? Reply in the thread: the clock pauses and Amber reviews it. If
you are right, the item is relabelled and no miss is counted.

**How it is scored.** Each deadline scores **on time 1, late 0.5, missed 0**, over the last 30 days.
Your rate is shown once you have 3 scored deadlines: **Trusted** at 85% or more, **Watch** at 70% or
more, **At risk** below that. No flag is raised until you have 5 scored items.

- **Confirmed-bug deadlines below 70% (over at least 4), or 3 or more missed confirmed-bug deadlines
  in 30 days:** flagged to Amber; you may lose the right to publish new slide types. When your rate is
  back at 85% or more, restoring it is proposed to Amber.
- **A confirmed bug with no fix or plan after 10 working days, or a dated plan more than 5 working
  days overdue with no fix:** the slide type is flagged for take-down (see "Standards owners and
  take-down" above).

Nothing happens automatically: every flag goes to Amber as a human decision, and you are told why
(see "Notifications").

### Notifications

You do not need to watch a queue. You are notified when a submission does not pass, when it is
approved, when an approved version could not be published automatically and why, when a take-down
or change is made to your slide type and why, and when your slide type goes live. Feedback deadlines
and reminders reach you in your slide type's thread in `#slide-developer-feedback`; a scoring flag
goes to Amber, and you are told her decision and why (see "Developer ownership after go-live").

- **Slack DM**: live.
- **A reply in your original submission thread**: live.
- **Email**: coming soon.

## 5. QA standard (owners: Lily and Amber)

Lily and Amber own this standard. The fleet checks it on every submission and resubmission; no human
needs to review it, except for the QA vote on a Gen 4 slide type that replaces a Gen 1 one (section 4). Only a broken
function fails it, under the rules in section 4 ("When the fleet QA check runs, and what it can reject").

A slide type **must**:

- Handle **edge cases** gracefully.
- **Score only as its Leaderboard points field says** (below).
- **Award leaderboard points by default when its Format is Quiz** (below).
- **Score the same way live and self-paced** (below).
- Use **same-origin frames** only with approval, and never run malicious code in them (below).

### Scoring matches Leaderboard points

Every answer a slide type records can reach the presentation's leaderboard and scoreboard, so what its
answer handler returns must match its **Leaderboard points** field (section 2), in every answer path
(the Audience view, the Self-paced View and any other place it records an answer):

- **Leaderboard points No**: the handler **never returns a scored result**. Every answer gets 0 points, no
 correct or wrong verdict (`CORRECT` / `WRONG`) and no streak outcome (`COUNT` / `BREAK`). A slide
 type that checks answers for its own display still records them unscored.
- **Leaderboard points Yes**: a correct answer
 **returns a scored result**, more than 0 points with a `CORRECT` verdict.

The Leaderboard points field decides. A Yes slide type reaches the leaderboard through the `Scored`
search keyword, or by opting its slides in to leaderboard scoring (the manifest setting
`enableLeaderboardScoring`, for a slide type that must not carry `Scored`); a No slide type uses neither.

**The fleet QA check checks it on every submit and resubmit.** Its scoring check runs the slide
type's answer handler on sample answers and compares the result with the field. A Leaderboard
points No slide type that scores is a broken function: the submission is not passed, with the answer path and the result it returned. A Yes slide
type that no sample answer scores is flagged in the check's notes, because the sample cannot know
every slide type's correct answer.

### Quiz slide types award leaderboard points

A slide type that calls itself a Quiz must reward the presentation's leaderboard, so users who pick a
quiz get the points they expect. This applies to every slide type with the **Quiz** Format (section 2),
including one that is both Quiz and Game. It does not apply to Game, Audience input or Content slide
types without Quiz.

- **Leaderboard points is Yes.** A Quiz-format slide type with Leaderboard points No is refused at
 submit and resubmit (section 4).
- **Points by default.** A fresh slide of the type, added with its default settings, awards **more
 than 0 points** to the presentation's leaderboard for a correct answer, in every answer path.
- **The presenter may change it.** The developer may offer presenter settings that change the points,
 or set them to 0 for that slide. The default is never 0, and no default setting turns scoring off.

**How it is checked.** On every submit and resubmit, the fleet QA check adds a fresh default-settings
slide and answers it correctly. No leaderboard points for that answer is a broken function: the
submission is not passed, with the answer path and the result it returned. This test runs on every round, even
on files unchanged since the last one (section 4). A slide type with no right
answer to score is not a Quiz: pick Game, Audience input or Content instead.

**Slide types already live that break it.** The fleet brings each one into line: either it is fixed to
award points by default, or, when the slide type has no right answer to score, its Format changes from
Quiz to Game. The owner is told which, and why. These slide types stay live meanwhile and are not
unpublished for this. This rule takes effect when Dave signs off this version (1.30).

### Same scoring live and self-paced

A slide type scores the same way in a live (presenter-paced) presentation and in self-paced play (a
self-paced presentation, Retake, an assignment or a course). The same answers give the same points,
the same verdict (`CORRECT`, `WRONG`, partially correct or ungraded) and the same streak outcome in
both. In particular:

- **One mechanism for each outcome.** An outcome is a host-posted bonus in both modes or a graded
 participant answer in both, never a bonus in one and a graded answer in the other, except the
 live settlement in the last difference below.
- **No rule in one mode only.** No speed bonus, point cap, point default, time limit or late
 cut-off that applies in one mode and not the other, except the three differences below.
- **No scoring branch on the mode.** Points, verdict and streak never depend on the presenter round
 (`roundToken`, round state), `audiencePacing`, the attempt id or presentation version 0.

Only three differences are allowed, because self-paced play has no presenter round, no host and no other participants:

- **The clock starts per learner.** Live times an answer from the presenter's round start; self-paced
 times it from when that learner first sees the question. A self-paced answer time is still that
 learner's real time: never 0, and a reload does not restart it.
- **The host can close a live round.** A live answer after the host stops submissions or closes the
 round is refused; self-paced play has no host to do that.
- **Rules that depend on other participants apply only in live play.** Team scoring (one teammate's
 result scoring the team, or a faster teammate's answer replacing yours), one participant's action
 moving another's points (taking or swapping score), and the round closing for everyone when one
 participant finishes it. Where live play moves points between participants through actions no
 answer of the affected participant carries, the host settles each participant once at the end of
 the round to the total its own game state holds. Self-paced play has no other participants and no
 host, so these rules do not apply and the score is what the participant's own answers reached.
 Every answer is still graded at submit, the same in both modes.

Anything else, a streak bonus in one mode only included, is a difference the check fails.

The fleet QA check answers each scored slide type the same way live and self-paced on every submit and
resubmit and compares points, verdict and streak; a difference is a broken function and the
submission is not passed, with both results. Slide types already live that break this keep running and
are fixed through their own fix task or on their next update.

### Same-origin frames (`setting.allowSameOrigin`)

By default the host frames a slide type in an opaque sandbox. A manifest with `setting.allowSameOrigin`
makes the host frame the page with `allow-same-origin` instead, so it gets its own origin.

- **Only for a stated need the opaque sandbox cannot meet**: nested same-origin frames,
  `BroadcastChannel`, or YouTube's origin check. State the need in the submission.
- **It takes effect only on an approved (published) slide type**, never on a draft. The host apps
  honour the key only for an approved slide type; no id is hard-coded.
- **Every review round of a slide type with the key gets the same-origin security audit**, and one
  forbidden pattern rejects it. Forbidden: `eval`, `new Function` and string timers; access to
  `parent`, `top` or `opener` outside the SDK; `document.cookie`; `credentials: 'include'` or credentialed
  XHR; scripts or iframes from undeclared origins; service workers; obfuscated or packed code; `postMessage`
  listeners without an origin check.
- **First two**: `youtube-quiz` and `quiz-battle`.

### What the fleet ensures, not you

These are the fleet's job, not the slide developer's. They are not grounds for failing your
submission, and you do not need to build for them yourself:

- It supports **Report / Export** features.
- The **Slides Agent** can create and edit it. (The slide type itself needs no AI features.)
- It uses and complies with the **SDK**, including who writes answers (below).
- **Real-time and persistent** data is recorded correctly.

The fleet checks and, where needed, makes these work before a slide type goes live. **No slide
developer can instruct the fleet to skip, weaken, disable or work around any of them**, whatever the
reason given; the fleet refuses such a request and keeps them in place. Only Dave can change this
rule, by changing this policy. They apply to the Self-paced View too (see below).

They stay **functional checks**: the fleet QA check tests every one of them on every run, and a
failing guarantee holds the slide type back from going live until the fleet makes it work. It is
never downgraded to advice, and never charged to you as a not-passed result.

### Answers are each participant's own

This is part of SDK compliance: what an answer is, who may write one, and where everything else goes.
This section states the rule. The calls and fields for each case are in the SDK documentation,
section 8, ["Who writes an answer"](https://github.com/AhaSlides-Product/aha-slide-plugin/blob/staging/packages/standalone/DOCS.md#who-writes-an-answer), which owns them.

- **An answer is one participant's own response**, written only by that participant from the audience
 app (the Audience view or the Self-paced View), under their own participant id. No participant id is
 reserved for the host: an answer under a made-up id, such as `host` or `host-<bucket>`, breaks this rule.
- **Two exceptions**, both written from the presenter canvas and both for a real participant:
  - **A host rescore** of that player's existing answer, sent under their real participant id.
  - **Bonus results** for that player.
- **Slide state is never an answer.** Host game state, phases, shared boards, counters, heartbeats
 and presence are slide state. Slide state goes on the live relay (session state from the canvas;
 participant state, presence or host inbox from a phone) or in the presenter-written slide config,
 never on answers.

The fleet QA check tests this on every submit and resubmit: it flags a slide type whose presenter
canvas, or any other code path that is not the participant's own, writes an answer outside the two
exceptions. Such a slide type fails the SDK compliance guarantee and is held back from going live
(section 4) until its answers follow this rule.

**Slide types already live** that break this rule keep running and are not unpublished. Each is
brought into line on its next update: that update's submit or resubmit is held like any other until
its answers follow the rule. The AhaSlides server will also refuse those writes once it enforces
participant tokens on answers; no date is set for that yet.

### QA standard for a Self-paced View

The fleet also tests the Self-paced View of every slide type that has one (every new Gen4 slide type) in a self-paced presentation, on a phone and on a
fullscreen desktop. A new Gen4 slide type without a working one does not pass. The rule is the same: the Self-paced View
**must** handle edge cases gracefully. The fleet checks in particular that:

- **One screen does the whole job.** A learner on their own can read the slide, answer, and see their
 result on the same screen, without the Canvas, a presenter or other participants. A step that needs
 a presenter (a reveal, a "next" or a timer start) never leaves the learner stuck: the result
 appears after the learner's own answer, when the slide closes or when the time runs out.
- **Navigation works.** The host's Next / Back bar is present and the view draws no copy of it. Any
 in-content step forward uses `xprops.audienceNextSlide()` / `audiencePrevSlide()`, keeps the
 learner's state when the host refuses, and never moves a learner who has not acted.
- **Quiz mode is consistent.** A scored quiz works in its declared mode (host quiz, or own quiz with
 `audienceQuizSelfPaced`): no repeated rules, no second timer, no points shown twice, and a reload
 or back / next keeps the clock and the answer.
- **Same scoring as live.** The same answers give the same points, verdict and streak as in a live
 presentation (section 5, "Same scoring live and self-paced").
- **Same behaviour as the Audience view.** Every host setting the Audience view honours (hidden
 results, closed submission, time limit, multiple submissions) is honoured, and an answer given in
 one view is restored in the other.
- **Results make sense alone.** The learner sees their own result (and the correct answer, for a
 slide type that has one) without relying on crowd results. A slide type whose results come from a
 crowd (a poll, a word cloud) shows the learner's own answer marked within the results so far.
- **Replays work.** The learner can play again; each attempt starts from a clean state, and an
 earlier attempt's result is not lost or mixed into the new one. Leaving and coming back resumes
 or restarts cleanly, never half-way through a broken state. Attempts are stored as section 2
 describes (decision 1); there is no replay cap to respect (decision 3).
- **It fits any screen.** It works from a small phone to a fullscreen desktop, in portrait and
 landscape, and survives a resize or rotation mid-attempt.
- **It works embedded.** It runs inside an embedding frame and makes no assumption that it owns the
 whole browser window. The fleet tests it embedded in the Audience app; a public embed page is not offered.
- **Live is unchanged.** The same slide type still works as before in a live presentation (Canvas and
 Audience views), and a live slide type that has no Self-paced View still falls back to its Audience
 view in a self-paced presentation.

**The fleet-owned guarantees above cover the Self-paced View too:**

- **Report / Export**: self-paced answers appear in reports and export, and it is clear which attempt
 is counted (section 2, decision 2).
- **Slides Agent**: a slide the Slides Agent creates or edits works in the Self-paced View with no
 extra steps, because the view reads the same content and settings (section 2).
- **SDK**: the view uses and complies with the SDK, including the navigation contract (section 2).
- **Real-time and persistent data**: every attempt is recorded correctly, and a slide type with
 Leaderboard points set to Yes adds the counted attempt's points only (section 2, decisions 1 and 2).

## 6. UI / UX standard (owner: Lan)

Lan owns this standard. The fleet checks it on every submission; no human needs to review it, but Lan
can still vote on a round, and a UI / UX change request sends it back as not passed (section 4). The fleet's
design-system, layout, style and taste findings against this standard are **advice** in the check's
notes and never reject a submission on their own; a keyboard-only failure (Accessibility, below) is a
broken function and does (section 4). Lan and the other standards owners can still
require a change, or take a slide type down, to meet it (section 4).

### The Settings view (editing view)

Must always comply with AhaSlides' design system and respect the presentation's theme settings,
whatever the slide type's UI style. No exceptions.

### The Presenting, Audience, Self-paced and Report views

The developer must **clearly declare** one of two UI styles. It applies to all four views: the
Presenting view (Canvas), the Audience view, the Self-paced View and the Report View.

- **Standard (default):** All four views **must comply** with the design system and respect the
 presentation's theme settings.
- **Immersive:** The four views need **not** comply with the design system or the theme settings; the
 slide type developer has full creative freedom. We still **encourage** them to partly align with the
 design system and the theme settings wherever possible, so that users see some continuity and
 consistency when the slide type is used in the same presentation as other slide types. The platform
 provides a full-screen mode on the Audience app for the Audience view.

**When a slide type can be Immersive:** games and simulation activities where immersion is an important
part of the UX can opt for the Immersive style. If immersion is not required, the slide type's UI style
is Standard. The standards owners reserve the right to change the choice.

### Media assets

- All media assets (slide-type icon, preview GIF, screenshots) must not conflict with AhaSlides'
 branding and design system.
- You must hold the **legal rights** to publish every media asset, including in-app assets.

### Accessibility

The implementation must comply with AhaSlides' accessibility standards. Most notably:

- Form elements in the **Settings view** and the **Audience view** must be accessible.
- The **Presenting view** must support keyboard-only use: full no-mouse, no-touch operation.

### Audio

The slide must follow the presentation's audio setting.

### UI / UX standard for a Self-paced View

The UI / UX standard also covers the Self-paced View of every slide type that has one (every new Gen4 slide type). It **must** meet these points:

- **One-screen layout.** Input and results share one screen with a clear order: the question or
 task, then the answer, then the result, then the way to play again. It is a merged design for this
 slide type's own mechanic, not the Canvas and Audience layouts stacked or side by side, and not one
 layout reused unchanged across slide types. Nothing important depends on a big screen to be read.
- **Width follows the mode.** It uses the full width, except a quiz in host-quiz mode, which sits in
 the narrow audience column under the host's quiz screens.
- **Host controls, not copies.** The Next / Back bar, the quiz timer (in host-quiz mode) and points
 overlay belong to the host; the view does not redraw them.
- **Responsive.** The layout adapts from a small phone to a fullscreen desktop, with no horizontal
 scrolling, no cut-off controls and touch targets that are easy to hit.
- **Replay is easy to find.** Playing again is a clear, labelled action once a result is shown,
 never a hidden gesture or a page reload.
- **UI style and theme.** The slide type's declared UI style (Standard or Immersive) applies to the
 Self-paced View as to the Presenting, Audience and Report views. Standard: it complies with the
 design system and respects the presentation's theme settings. Immersive: neither is required, but
 partly aligning with both is encouraged for continuity with the other slide types in the deck.
- **Accessibility.** Its form elements meet the participant-view rule (accessible form elements), it
 uses the design system's audience components and keeps to the Audience view's contrast and
 touch-target rules, and
 it supports keyboard-only use as the Presenting view does: a learner can play, see the result and
 replay with no mouse and no touch.
- **Audio.** It follows the presentation's audio setting, like every other view.
- **Media assets.** The same rules apply as for the other views (Media assets, above).

## 7. Marketing standard

There is no separate marketing reviewer. AhaSlides' agents (the fleet) check every submission against
the rules below, before approval and when a slide type changes. If the **name, subheading, description, categories or
visuals** fail a rule, the fleet fixes them itself where it can and tells the owner what it changed. Branding and asset rights for visuals are covered by the UI / UX standard under section 6.

### 7.1 Rules for all copy: name, subheading and description

- **Ethical.** No violence, sexual or offensive language, racism or swear words, including slang and puns.
- **No other brands.** No product or company names, especially well-known SaaS brands, unless the word is also an everyday one. Exception: a slide type that genuinely works with a platform may name it, spelt exactly as the brand does (YouTube Quiz). Section 7.6 covers its visuals.
- **No implied endorsement.** The name and copy must not suggest another company made or approved the slide type. Once third-party developers join, they must not imply AhaSlides made theirs.
- **Clear English.** Natural English that a non-native speaker understands. US or British spelling are both fine, but use one consistently within a listing.
- **Related to how it works.** The copy must reflect how the slide type works or what it is used for. If it doesn't, the fleet fixes the copy where it can, as set out in section 7.7.
- **Unique.** Not identical or confusingly close to an existing slide type, built-in or third-party.
- **True.** It claims only what the slide does today. No "AI", "live" or "unlimited" unless that is true. Privacy claims too: say "anonymous" or "GDPR compliant" only if the slide really works that way.
- **Safe for school.** Many presenters are teachers. No gambling words, and nothing unsuitable for under-13s. Not "Casino", "Slot Machine" or "Bet".
- **No links or contact details.** No URLs, email addresses or social media handles in the name, subheading or description.
- **No promo or ranking words.** No "best", "#1", "top", "new" or "ultimate".
- **No price or plan words.** No "free", "sale" or "Pro only" in the name or subheading. Plan limits belong on the paywall, not in the listing.
- **Clean formatting.** No emoji, ALL CAPS or repeated symbols ("!!!", "***").
- **Capitalisation.** The name is in Title Case, like a product name: Duck Race, Spinner Wheel, YouTube Quiz. The subheading and description use normal sentence capitalisation.

### 7.2 Name

- **30 characters max.** No limit on the number of words.
- **Says what it does.** Use the common name people already search for: Word Cloud, Spinner Wheel, Mind Map.
- **Never a trademarked name**, even a well-known one, except the platform a slide type genuinely works with (section 7.1). Use Word Guess, not Wordle; Quiz Board, not Jeopardy. Copy the type of name, never another product's look or UI.
- **No "AhaSlides" in the name.**
- **Banned filler words.** No "plugin", "add-on", "app", "slide type", "beta", "v2", "Pro" or "Ultimate".
- **No category padding.** Don't add "Quiz" or "Game" just for search; the Format field does that. The word is fine when it is part of the common name. Quiz Board and Word Guess are fine; Spinner Wheel Quiz Game is not.
- **No workaround respellings.** A rejected name can't come back as a near-copy, such as Wurdle after Wordle.
- **No renaming after launch.** You can rename your slide type until it is first published, and each new name is checked against this section. While an approved version waits to be published its name is fixed: submit a new version and rename it during that review. Once the slide type has been live, its name stays fixed, even if it is later unpublished. If a change is truly needed, only an AhaSlides admin can make it, and the new name is still checked against this section.

### 7.3 Subheading (tagline)

- **One sentence, 60-120 characters.**
- **What the audience does and what they get.** For example: Rate statements together and watch a live spider chart take shape.
- **Adds something.** Don't just repeat the name, and skip filler like "fun", "engaging" or "interactive" unless it adds meaning.
- **Plain words.** No acronyms, slang or jokes, because they don't translate.

### 7.4 Long description

- **300-700 characters, in 2-3 short paragraphs.** It is required before approval.
- **Fixed structure:** (1) what it is and how it works; (2) 2-3 concrete use cases with their context, such as a classroom, workshop or event; (3) how to set it up, in up to 3 steps.
- **Speaks to the presenter** as "you", in plain words and short sentences, with no developer jargon.
- **No keyword stuffing.** The same keyword appears at most 5 times. No lists of brands, places or events added for search.
- **No testimonials, ratings or user counts.** We can't verify them.
- **No unprovable claims**, such as "most popular" or "loved by millions".

### 7.5 Categories and search keywords

- **At most 2 Formats and 3 Purposes**, so a slide type doesn't appear in every section of the picker.
- **Tags must match what the slide really does.** No keyword stuffing.

**Seasonal slide types.** A slide type tagged with a Season is promoted only in its season:

- **In season**: shown from 4 weeks before the event date to 2 days after it, by the presenter's
  local date. The season calendar is owned by the platform and stores each year's date for moving
  events (Lunar New Year, Easter).
- **Off season**: it stays live. The picker stops promoting it (browse sections, "For you", the
  spotlight), but it stays findable by name in search, and every existing slide that
  uses it keeps working: render, present, duplicate and report.
- **The Slides Agent** offers a seasonal slide type off season only when the user names the theme.
- Do not take a seasonal slide type down after its season. Untagged slide types are unaffected.

### 7.6 Visuals

- **The preview GIF shows real use within 10 seconds**, and matches what the copy promises.
- **No misleading results.** Demo data is fine, but the GIF and screenshots show only results the slide can really produce. No made-up "10,000 votes".
- **No competitor logos or third-party brands** in the GIF or screenshots. Exception: a slide type that genuinely works with a platform may show that platform's content in use (a YouTube video in YouTube Quiz), but never its logo as the icon.
- **No fast flashing.** Nothing in the GIF flashes more than 3 times a second, as that can trigger seizures (WCAG 2.3.1).
- **Branding and asset rights** for the icon, GIF and screenshots are covered by the UI / UX standard under section 6, Media assets.

### 7.7 Pass/fail checks the fleet runs

- A new user can explain how the slide works from the name and subheading alone.
- The preview GIF matches what the copy promises.
- The copy passes a spell-check and a banned-word filter.
- Every rule in sections 7.1-7.6 passes, except branding and asset rights (section 6). Anything that fails (capitalisation, length, spelling, trademark, ethics, safe for school, a misleading claim) is fixed by the fleet where it can, which notes the change and the subsection number (such as 7.2) for the owner.

**How the checks are enforced:**

- **Automatic rules at submission.** The rules a machine can check (lengths, Title Case, banned and filler words, links, emoji, ALL CAPS, repeated symbols, the Format and Purpose caps) are checked when a slide type is first submitted. A submission that breaks one is refused with a list of the failing rules and their subsection numbers. Later edits to the name, subheading, description or categories are checked the same way, on the fields that change.
- **The fleet copy check is part of approval.** Every submission and resubmission waits for the fleet's copy check. Until it is recorded, the submission is not approved, even when the fleet QA check has passed. A pass, with the QA check, completes the approval. If a fix needs the owner (the fleet cannot fix it alone), the check fails, the submission reads as not passed, with notes on what to change and the subsection number, and the owner fixes it and resubmits. Editing the copy before approval resets the check.
- **Earlier slide types are grandfathered.** Slide types first submitted before version 1.11 are not held to the automatic rules or the copy check, on edits or resubmissions. A draft never submitted before then follows them from its first submission.

## 8. Approval & change history

**Dave approves changes to this policy.** No change takes effect until Dave has approved it, and
each approved change is recorded below. **One exception:** Amber updates and approves section 4,
"Developer ownership after go-live", directly (delegated by Dave, 23 December 2026).

| Version | Date | Change | Approved by |
| --- | --- | --- | --- |
| 1.0 | 11 September 2026 | Initial internal edition: submission package, weekly review process, QA / UI-UX / marketing criteria. | Pending (Dave) |
| 1.1 | 15 September 2026 | Documented the live review portal: how you submit (submission dashboard and Submit-new flow, submission types and their differences), per-reviewer status and comments, reviews editable until full sign-off, and submitter notifications (Slack DM and origin-thread reply live, email coming soon). Reviewer roles, submission package and weekly SLA unchanged. | Dave |
| 1.2 | 15 September 2026 | Added section 3, "How you submit", with UI captures of the Submitter view (submission dashboard and the Submit-new-slide-type form) and a description of the two submission types (Upload bundle vs first-party reference) and their difference. Renumbered the review, QA, UI/UX, marketing and change-history sections accordingly. | Dave |
| 1.3 | 16 September 2026 | Made the slide type name an explicit mandatory field; rewrote "How you submit" to the two methods (Agent Fleet and web); exposed the developer portal link for tracking progress; kept the human-readable page concise and added an FAQ to it. | Dave |
| 1.4 | 22 September 2026 | QA reviewer assignment is now fixed per slide type internally: each slide type keeps the same QA reviewer (Lily or Amber), picked at random at first submission, across every resubmission. Kept reviewer-side and not shown to submitters. Enforced in the review portal. UI/UX and marketing reviewers unaffected. | Dave |
| 1.5 | 25 September 2026 | Clarified the QA AI rule: a slide type is rejected if the AhaSlides Slides Agent cannot create or edit it. It does not need AI features of its own; the earlier wording ("does not support AI features") was misread as requiring generative-AI actions in the editing panel. | Dave |
| 1.6 | 28 September 2026 | Tightened the wording of the QA AI rule. Meaning unchanged. | Dave |
| 1.7 | 29 September 2026 | Reworked the slide type attribute fields in section 2, "What you submit": Category is now Format (Quiz, Game, Audience input, Content); Ideal audience size is now Audience size, with Medium 10-39 and Large 40-199; Best for is now Setting; UI style is a required field, exactly one of Standard or Immersive (the presenter big-screen view); new required Leaderboard points field (Yes or No: does the slide add points to the presentation's leaderboard). Purpose is unchanged. Tags are described as Search keywords, hidden from users. | Dave |
| 1.8 | 7 October 2026 | Added "Random pick" to the Purpose options in section 2, "What you submit" (lucky draws, raffles, random teams or mission assignment). | Dave |
| 1.9 | 7 October 2026 | Added the marketing guideline to section 7 (marketing review): rules for the name, subheading, long description, categories and visuals, plus the marketing reviewer's pass/fail checks and the fix-or-reject rule. | Dave |
| 1.10 | 15 October 2026 | Removed the marketing approval gate: submissions now need two approvals (QA and UI / UX). Section 7 stays as the marketing standard, but the fleet checks every submission against it and fixes any failing name, subheading, description, category or visual copy itself, notifying the owner, instead of a marketing reviewer approving or rejecting. Also resolved four conflicts in the v1.9 guideline: section 2 states the 7.5 cap (at most 2 Formats and 3 Purposes); section 4 names marketing copy as the one exception to "reviewers will not fix"; fixes cite the subsection number (such as 7.2), as the rules are unnumbered; 7.6 hands branding and asset rights to UI/UX section 6. | Dave |
| 1.11 | 16 October 2026 | How section 7 is enforced (review decisions on slide-type-creator PR #2687): the rules a machine can check are enforced at first submission and on later copy edits, and a failing submission is refused with the failing rules listed; the fleet copy check is now part of approval, so a submission stays in review until it passes, and a check that needs the owner's fix reads as rejected with notes; renaming an approved or live slide type is admin-only (section 7.2); slide types first submitted before 1.11 are grandfathered. Sections 4, 7, 7.2 and 7.7 updated. | Dave |
| 1.12 | 16 October 2026 | Narrowed the QA rejection rule in section 5 to edge cases only. Report / Export support, Slides Agent create and edit, SDK compliance and correct real-time and persistent data are now the fleet's job, not the slide developer's, and no longer grounds for rejection; no slide developer can instruct the fleet to skip, weaken or work around them. | Dave |
| 1.13 | 16 October 2026 | Style-only: sentence case and punctuation in line with the AhaSlides design system; no change in meaning. | Dave |
| 1.14 | 19 October 2026 | Section 7.2 Name: removed the 3-word cap and raised the character cap from 24 to 30. The automatic check at submission follows the same rule. | Dave |
| 1.15 | 20 October 2026 | Added the post-approval step in section 4: once both reviewers approve, a slide type that has never gone live is held as "Approved, awaiting samples" until the submitter saves at least 5 sample presentations via AhaSlides share link, each showing a different use case (5 presentations, 5 use cases). Slide types already live are not affected, and saved samples carry over on resubmit. Templates stay optional at submission. | Dave |
| 1.16 | 20 October 2026 | Added the optional Self-paced View (pilot: Picture Clues, AHA-48978): a one-screen, responsive, embeddable view that combines what the Canvas and Audience views do, used in place of the Audience view in self-paced presentations, with fallback to the Audience view. Section 2 describes it and lists the open tech decisions; section 3 adds its bundle file; section 4 treats adding one as a change reviewed as usual; section 5 adds what QA checks (one screen, results alone, replays, any screen, embedded, live unchanged) and extends the fleet-owned guarantees to it; section 6 adds what UI / UX checks (one-screen layout, responsive, replay, UI style and theme, accessibility including keyboard-only use, audio). Rules that depend on engineering calls are marked "Pending tech decision (Loi)". View-only slide types are noted as future, not yet accepted. | Dave |
| 1.17 | 23 October 2026 | Self-paced View is now required for every new Gen4 slide type (standing rule since 21 October 2026); slide types already live without one keep the Audience view in self-paced presentations. Resolved the open tech decisions the shipped platform answers: the manifest field (`selfPacedUrl`, file `self-paced-view.html`), presenter-driven steps with no presenter (the learner's own answer reveals), the SDK contract (host Next / Back bar and `xprops.audienceNextSlide`, `audiencePrevSlide`, `audienceSlideNavigation`) and where it runs (Audience app only, no public embed page). Added the quiz modes (plain, host quiz, own quiz), the merged one-screen design rule and the same-rules-as-Audience rule. Section 2 rewritten; section 3 names the bundle file; section 5 adds navigation, quiz-mode and Audience-parity checks and drops the resolved pending notes; section 6 adds merged design, width and host-control checks. Still open: attempt storage, which attempt counts, and a replay cap. | Dave |
| 1.18 | 28 October 2026 | Added the optional Season field (section 2) and the seasonal promotion rule (section 7.5, SLPL-805): a seasonal slide type is promoted only from 4 weeks before its event to 2 days after, stays live and findable by name in search off season, existing slides keep working, and the Slides Agent offers it off season only when the user names the theme. | Dave |
| 1.19 | 28 October 2026 | Removed the human QA and UI / UX review of submissions (SLPL-1074). A submission is approved when the fleet's QA check and copy check pass, and approved slide types go live automatically (upload bundle) or via the repo PR merge (first-party); the weekly Monday rhythm and the reviewer table go. Sections 5 and 6 become the QA standard and the UI / UX standard, applied by the fleet. New in section 4: standards owners (Lan, Lily, Amber, Trent) keep the right to take down or change any slide type; how slide types are labelled in the picker (AhaSlides Official, Verified developer, Beta badge logic, New badge dropped); user feedback goes straight to `#project-slide-developer-feedback`. Sample presentations stay requested but no longer hold go-live. Sections 1, 2, 3 and 7 reworded to match. | Dave |
| 1.20 | 6 November 2026 | Narrowed the fleet QA check (SLPL-1802, Amber). It runs only when a slide type is submitted or resubmitted to Slide Lab, never on edits or Slack conversations. Only a broken function rejects a submission (an edge case that breaks it, a control unusable by keyboard); a failing fleet-owned guarantee holds go-live until the fleet makes it work but is never charged to the developer; design-system, layout, style and taste findings become advice in the notes. A resubmission cannot gain new rejections in files unchanged since the last checked round. A suspected platform bug is reproduced without the slide type before it is charged to the developer. A rejection never triggers changes the developer did not ask for. A Gen 4 slide type that migrates a Gen 1 or Gen 3 one skips the fleet QA check and needs a human QA check and approval (Lily or Amber). The fleet-owned guarantees stay functional checks. Sections 1, 4, 5 and 6 updated. | Dave |
| 1.21 | 6 November 2026 | Picker labels follow the submitter (SLPL-1546, Lily). AhaSlides Official goes to slide types submitted by a Core team developer (Lan, Amber or Lily) and to native slide types, shown as a filled solid-pink check seal; every other developer's slide types show Verified developer as a solid-pink outline seal. The badge shows only next to the developer name, never next to the slide type in the picker. A Gen 4 rebuild of a Gen 1 slide type keeps its submitted developer name instead of being forced to "AhaSlides". The Beta badge rule is unchanged. Section 4 updated. | Dave |
| 1.22 | 6 November 2026 | Sample presentations are now created automatically (SLPL-1084): once a slide type that has never gone live is approved, AhaSlides creates 5 sample presentations that use it, each showing a different use case, and saves them as its samples. The submitter can replace or add to them at any time (at least 5, each a share link showing a different use case). Samples still do not hold go-live, and saving them never publishes or unpublishes. Slide types already live are not affected, and saved samples carry over on resubmit. | Dave |
| 1.23 | 6 November 2026 | Corrected the automatic samples wording to match how it runs (SLPL-1084). Samples are created when a new slide type is first published, or on approval if it has no publish step, topping up to 5 and keeping any the submitter saved. Submitters may save any number from 1. A live slide type with a publish step gets any missing samples when an update is published. If the update moves to a new page, its samples are rebuilt, replacing any saved; on the same page, saved samples carry over. Other live slide types are not affected. | Dave |
| 1.24 | 6 November 2026 | UI style rules restated (SLPL-1833, Dave). The Settings view (the editing view) must always comply with the design system and respect the presentation's theme settings, whatever the UI style. The UI style covers four views: Presenting (Canvas), Audience, Self-paced and Report; Standard means all four comply with the design system and respect the theme settings; Immersive gives the developer full creative freedom, while partly aligning with the design system and theme is encouraged for continuity with other slide types in the same presentation. Immersive is only for games and simulation activities where immersion is an important part of the UX; otherwise a slide type is Standard. Sections 2 and 6 updated; the views are now named Settings, Presenting, Audience, Self-paced and Report. | Dave |
| 1.25 | 19 November 2026 | Scoring must match Leaderboard points (SLPL-2846, Tony). A slide type with Leaderboard points No never returns a scored result in any answer path: 0 points, no `CORRECT` / `WRONG` verdict, no streak `COUNT` / `BREAK`. A slide type with Leaderboard points Yes returns a scored result for a correct answer. The field decides: Yes reaches the leaderboard through the `Scored` search keyword or the `enableLeaderboardScoring` opt-in, No uses neither. New scoring check: Slide Lab runs the answer handler on a sample answer on every submit and resubmit, and a No slide type that scores is a broken function (not passed); a Yes slide type no sample answer scores is flagged in the notes. Sections 2, 4 and 5 updated. | Dave |
| 1.26 | 4 December 2026 | Same-origin frames (SLPV-432, Tony). A manifest `setting.allowSameOrigin` frames the slide type with `allow-same-origin`, only for a stated need the opaque sandbox cannot meet, only once approved (published), never a draft, and never by hard-coded id. Every review round of a slide type with it runs the same-origin security audit and is rejected on any forbidden pattern (`eval`, `new Function`, string timers, `parent` / `top` / `opener` access outside the SDK, `document.cookie`, credentialed requests, undeclared scripts or iframes, service workers, obfuscated code, `postMessage` listeners without an origin check). `youtube-quiz` and `quiz-battle` are the first two. Section 5 updated. | Dave |
| 1.27 | 8 December 2026 | Answers are each participant's own (SLPL-4113, Tony). An answer is one participant's own response, written only by that participant from the audience app (the Audience view or the Self-paced View) under their own participant id; no participant id is reserved for the host, and an answer under a made-up id such as `host` or `host-<bucket>` breaks the rule. Two exceptions, both from the presenter canvas for a real participant: a host rescore of that player's existing answer under their real participant id, and bonus results. Slide state (host game state, phases, shared boards, counters, heartbeats, presence) goes on the live relay (session state from the canvas; participant state, presence or host inbox from a phone) or the presenter-written slide config, never on answers. The calls and fields now live only in the SDK documentation's "Who writes an answer", which section 5 links instead of repeating them. Part of SDK compliance: the fleet QA check tests it on every submit and resubmit, and a slide type that breaks it is held from going live. Slide types already live that break it keep running, are not unpublished and are brought into line on their next update; the server will refuse such writes once it enforces participant tokens on answers (no date set). Also settled the three Self-paced View replay decisions by what has shipped and dropped their *Pending* notes: each replay is its own attempt stored apart from the live session (presentation version 0, labelled with the attempt); the leaderboard counts the highest-scoring attempt, or the latest when the presentation is set to; the report export lists every attempt (how PDF export shows them stays open); there is no replay cap. Section 2 now says live and self-paced answers share storage only within a self-paced presentation, and a replay's answers are read through the SDK. Sections 2 and 5 updated. | Dave |
| 1.28 | 8 December 2026 | Same scoring live and self-paced (SLPL-4266, Tony). A slide type scores the same way in a live presentation and in self-paced play (a self-paced presentation, Retake, an assignment or a course): the same answers give the same points, verdict (`CORRECT`, `WRONG`, partially correct or ungraded) and streak outcome. An outcome is a host-posted bonus in both modes or a graded answer in both; no speed bonus, point cap, point default, time limit or late cut-off in one mode only; points, verdict and streak never branch on the presenter round (`roundToken`, round state), `audiencePacing`, the attempt id or presentation version 0. The fleet QA check compares a live and a self-paced answer on every submit and resubmit, and a difference is a broken function (not passed). Slide types already live that break it keep running and are fixed through their own fix task or on their next update. Only three differences are allowed: the clock starts per learner self-paced (never 0, not restarted by a reload); the host can close a live round; and rules that depend on other participants (team scoring, one participant's action moving another's points, the round closing for everyone when one participant finishes it) apply only in live play, where the host settles points moved by others once at the end of the round, while self-paced scores the participant's own answers and every answer is still graded at submit in both modes (Tony, A4). Section 5 updated. | Dave |
| 1.29 | 9 December 2026 | Every slide type developer must have a public AhaSlides Profile page (SLPL-4537, Dave). Public means name, headline and short bio filled and visibility Everyone (listed in the Library and searchable); "Anyone with the link" and "Only me" do not count. Slide Lab refuses Submit for review until the owning account has one, linking to Presenter app > Profile > Public profile. Approving a slide type adds a developer role to that profile, which puts the page live, with no separate profile review. Publish checks again: a profile hidden or removed since blocks publishing and updates. Developers with slide types already live get 30 days from when this version is signed off; after that their updates are refused, but live slide types stay up and are never unpublished for this. Slide types AhaSlides builds sit under one AhaSlides team profile. The Library slide type page and the slide picker show `By <developer name>` linking to the profile. Takes effect when this version is signed off. Sections 3 and 4 updated. | Dave |
| 1.30 | 10 December 2026 | Quiz slide types award leaderboard points (SLPL-4632, Dave). A slide type with the Quiz Format, including one that is both Quiz and Game, must have Leaderboard points Yes, and a fresh slide with default settings must award more than 0 leaderboard points for a correct answer. The developer may offer presenter settings to change the points or set them to 0, but the default is never 0. Game, Audience input and Content slide types are unaffected. Slide Lab refuses a submit or resubmit of a Quiz-format slide type whose Leaderboard points is No; the fleet QA check tests that a fresh default-settings slide awards points, and failing it is a broken function (not passed). A slide type with no right answer to score is not a Quiz. Slide types already live that break it are brought into line by the fleet (fixed to award points by default, or their Format changed to Game when they have no right answer to score), with the owner told; they are not unpublished meanwhile, and this is the second exception to "Fixes are yours to make". The Quiz points test runs on every round, even on files unchanged since the last one. Takes effect when this version is signed off. Sections 2, 4 and 5 updated. | Dave |
| 1.31 | 23 December 2026 | Developer ownership after go-live (Amber, 23 December 2026). Dave delegates updating and approving this section to Amber from now on (section 8). Section 4 "Feedback reaches the developer" is replaced by "Developer ownership after go-live": each live slide type has one thread in `#slide-developer-feedback` (renamed from `#project-slide-developer-feedback`) with its developer tagged once; community and picker comments are answered with Reply on the customer's comment; dislikes from 3 different people within 7 days open an issue; `#customer-requests` items get a yes, no or later decision with a reason within 3 working days (starting to build counts); `#customer-issues` bugs get a response within 1 working day and a fix within 5 or a dated plan. Clocks run only when the developer is personally @-tagged, with one reminder after a deadline. Bug ownership test and "likely slide, unconfirmed"; SDK, app and network problems are never the developer's. A disputed label pauses the clock for Amber to review. Scoring: on time 1, late 0.5, missed 0, over 30 days after 5 scored items; below 70% on confirmed bugs or 3 or more misses is flagged to Amber and may cost the right to publish new slide types; a confirmed bug with no fix or plan after 10 working days is flagged for take-down. Nothing is automatic. "Standards owners and take-down" and "Notifications" updated to match. | Dave |
| 1.32 | 24 December 2026 | Policy matched to how submission, approval and feedback run today (SLPL-5882, Amber). Section 3: the developer portal is Slide Lab at `slide-lab.ahaslides.io/developer` (was `staging-slides-marketplace.ahaslides.io`); the submission types are Hosted page (default, Gen4: Slide Lab snapshots the page's files) and First-party (reference), as Upload bundle is no longer offered; a launched slide type is resubmitted from its original thread; a not-final feedback round never goes live. Section 4: a passed hosted page is published automatically by Slide Lab (first version and updates), a refused publish waits on the Publish tab for a reviewer and is retried for up to 24 hours when the failure is Slide Lab's own; standards owners (Lily and Amber for QA, Lan for UI / UX) can still vote on a round; the scoring check is part of the fleet QA check, not a Slide Lab gate; Slide Lab refuses a render-blocking cross-origin stylesheet at submit and publish; a Gen 4 slide type replacing a Gen 1 one gets the fleet QA check plus a QA vote by Lily or Amber, one replacing a Gen 3 one is approved on the fleet's checks, and a Gen 3 replacement must carry its Examples across before it can be published. Notifications add approval and an automatic publish that could not go through; scoring flags go to Amber. "Developer ownership after go-live": comments and dislike issues have a 1 working day response clock; untagged items go to the developer tagged at the top of the thread; a reminder on the due day and one the day after a miss; the rate shows from 3 scored deadlines (Trusted 85%, Watch 70%) and flags need 5 scored items; the publish flag counts confirmed-bug deadlines only (below 70% over at least 4, or 3 missed), with a restore proposal at 85%; a dated plan 5 working days overdue also flags take-down. Section 5 updated to match. | Dave |
| 1.33 | 25 December 2026 | Slide types that have been unpublished are never published automatically (SLPL-2099, Amber). Automatic publishing already skipped a slide type that has been taken down; the policy now also says it skips one that has been unpublished, and an update of either, and that republishing stays with a person. This is how Slide Lab already works. Section 4 updated. | Dave |
| 1.34 | 29 December 2026 | Renaming before the first publish (SLPL-6243, Amber). A developer can rename a slide type until it is first published, even when an earlier version was approved; before, the first approval fixed the name. An approved version waiting to be published keeps its name until a new version is submitted, so no name goes live unchecked. After the first publish nothing changes: only an AhaSlides admin can rename, including a slide type that was later unpublished. Takes effect when this version is signed off. Section 7.2 updated. | Pending (Dave) |

To propose a change: raise it, have it drafted, and route it to Dave for approval. Once approved, add
a dated row here and bump the version.
