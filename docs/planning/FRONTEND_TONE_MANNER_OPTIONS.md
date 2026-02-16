# Diary Toon App Tone & Manner Options (Planning)

Date: 2026-02-16  
Scope: Flutter MVP UI direction aligned with `PRD.md`

## Product Constraints to Respect

- Core goal is habit reinforcement via diary -> toon completion.
- Mobile-first, all-age, low-friction writing and review flow.
- Failure and retry moments are frequent risk points (generation delay/failure, review fatigue).
- Default privacy is private, so trust/safety tone must be clear.

## Tone Option A: Cozy Reflection

- Keywords: warm, calm, reassuring, personal
- Suitable users: diary habit users who want emotional safety
- UI signals: soft contrast, rounded cards, gentle transitions, conversational microcopy
- Risk: may feel less "share-worthy" for SNS-centric users
- Best fit screens: diary writing, settings/privacy, cold-storage restore states

## Tone Option B: Creator Studio

- Keywords: confident, productive, editorial, outcome-focused
- Suitable users: users motivated by publish/share result
- UI signals: stronger hierarchy, timeline/progress framing, clearer CTA prominence
- Risk: reflection experience can feel utilitarian
- Best fit screens: toon generation/review, gallery sorting, sharing entry

## Tone Option C: Playful Toon Lab

- Keywords: playful, expressive, experimental, youthful
- Suitable users: users wanting creative fun over journaling ritual
- UI signals: richer accents, bold iconography, dynamic scene transitions
- Risk: may conflict with broad age coverage and privacy-sensitive diary context
- Best fit screens: toon preview/review, gallery browsing

## Tone Option D: Quiet Premium

- Keywords: minimal, premium, focused, restrained
- Suitable users: users preferring distraction-free writing and polished output
- UI signals: sparse layout, strong typography rhythm, low-noise interaction
- Risk: weaker emotional engagement for early retention loop
- Best fit screens: auth, diary, gallery detail

## Recommended MVP Direction

Recommendation: **A + B hybrid**

- Base layer: Option A for trust and habit formation in diary/auth/settings.
- Action layer: Option B for generation/review/gallery/share completion momentum.
- Reasoning:
  - PRD success metric emphasizes generation/share completion, so action clarity is mandatory.
  - Diary domain requires emotional safety and privacy confidence, so warm baseline is needed.
  - Hybrid reduces review fatigue by balancing calm mood with progress visibility.

## Screen-level Tone Mapping (MVP)

- Auth: warm trust + short, direct copy
- Diary Write: calm reflection, low cognitive load
- Toon Generation/Review: progress-forward, explicit status/retry affordance
- Gallery: creator-oriented sort/filter clarity, but personal memory framing
- Settings: privacy-first explanatory tone, no ambiguous labels

## Error/State Copy Style Cases

- `error_retryable`: neutral, actionable, include retry + `trace_id`
- `error_blocking`: firm but non-blaming, primary CTA from `user_action`
- `empty` (gallery): motivating first-create CTA, not punitive
- `partial_failure`: preserve available content and disclose sync issue briefly

## Copy Variants to A/B Test Later

- Variant 1 (gentle): "천천히 괜찮아요. 잠시 후 다시 시도해볼까요?"
- Variant 2 (direct): "생성에 실패했습니다. 다시 시도하거나 구독 상태를 확인하세요."
- Variant 3 (progressive): "거의 완료됐어요. 마지막 확인 후 게시하면 전시관에 추가됩니다."

## Guardrails

- Avoid overly childish visuals that reduce trust in private diary handling.
- Avoid hyper-technical error wording; keep support details in secondary line.
- Keep visual identity consistent with contract state handling priority over decorative motion.
