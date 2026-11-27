# High-Score Upgrade Playbook

Turn a diagnosis into a change the writer can actually make. "Fix grammar" and "use better vocabulary" are not advice. Every upgrade must name the exact words, show the replacement, say which rubric criterion it improves, and give a reusable rule.

## Upgrade Record Format

```json
{
  "position": "第X段第X句",
  "gain": "high | medium | low",
  "criterion": "词汇资源 | 语法范围与准确性 | 任务回应 | 语言准确性 ...",
  "before": "exact words from the draft",
  "after": "concrete replacement",
  "why": "why this raises the score under the selected rubric",
  "rule": "a reusable principle the writer can apply next time"
}
```

- `gain` is ranked by score impact, not by how impressive the rewrite looks.
- `criterion` must use the selected exam's own criterion names.
- `rule` must be transferable beyond this single sentence.
- Do not add facts, data, or opinions the writer did not provide. Upgrade form, not unsupported content.

## Ranking Upgrades by Score Gain

Order by the following priority, then adjust for the selected exam:

1. **Task failure** (highest): off-topic, missing required parts, no IELTS overview, no thesis, missing 考研 content points. These cap the score regardless of language quality.
2. **Systematic errors**: repeated subject-verb agreement, tense drift, sentence fragments, word-form errors. One rule fixed several times beats seven unrelated corrections.
3. **Collocation and precision**: the fastest lexical gain; a correct but unnatural phrase keeps a candidate at Band 6 / CET 8-point band.
4. **Sentence variety and control**: add one accurate complex structure; split one overloaded sentence.
5. **Register and cohesion**: formal tone, explicit logical links, reference and substitution.
6. **Fine polish** (lowest): rhythm, intensifiers, minor repetition.

## Exam-Specific Levers

### 四级 CET-4 (15 分制，总体印象评分)
Official bands: 14 (切题、思想清楚、文字通顺连贯、基本无错), 11 (切题、思想清楚、文字连贯、少量错误), 8 (基本切题、勉强连贯、错误相当多), 5, 2.
- Priority: stay on topic, finish the required structure, make meaning clear, cut basic grammar errors.
- High-score move: one clear topic sentence per body paragraph plus one concrete example. Accuracy beats difficult vocabulary.
- Report the 4/4/4/3 internal breakdown as diagnostic guidance, not an official subscore.

### 六级 CET-6 (15 分制)
- Priority: accuracy plus lexical range, natural collocations, varied sentence patterns, explicit links between ideas.
- High-score move: replace vague labels with precise nouns/verbs, add one purposeful complex sentence per body paragraph, connect paragraphs with a clear logical relation.

### 考研英语大作文 (20 分制，B 节)
Official bands: 17–20 (内容要点完整、语法结构和词汇丰富、语言自然流畅、衔接有效、格式语域恰当), 13–16 (要点基本完整、结构词汇较丰富、基本准确), 9–12, 5–8, 1–4.
- Priority: cover every content point, show a clear argument chain, use formal written English, avoid spoken phrasing.
- High-score move: topic sentence → reason → concrete example → link back; vary structure without losing accuracy.

### IELTS Academic Task 1 (Band 1–9)
- Priority: overview, selected key features, accurate data, meaningful comparisons, objective tone.
- High-score move: write a clear `Overall` sentence, group similar data, compare rather than list, and use precise comparison language (`rose sharply`, `remained stable`, `was roughly twice as high as`).
- Common ceiling: no overview caps Task Achievement around Band 5–6; listing every number without selecting key features also caps it.
- Style rule: formal/neutral, no personal opinion, no bullet points.

### IELTS Academic Task 2 (Band 1–9)
- Priority: answer every part of the prompt, clear position throughout, ideas extended and supported, logical paragraphing.
- High-score move: paraphrase the question, state the position directly, develop each body paragraph with explanation plus a specific example, and conclude by restating the position.
- Common ceiling: over-generalisation, unsupported claims, and memorised phrasing cap Task Response at Band 6–7.
- Lexical rule: accuracy and appropriacy of word choice matter more than rare words; inappropriacies keep the band at 7 or below.

## Turn a Diagnosis into a Rewrite

Follow this sequence for each upgrade:

1. Quote the exact original clause.
2. State the intended meaning in one plain sentence.
3. Name the single dimension that limits the score.
4. Produce a replacement that preserves the meaning and fixes that dimension.
5. Explain the rubric effect in one sentence.
6. Extract the reusable rule.

Example:

- before: `Nowadays, the development of artificial intelligence have changed the way we live and study.`
- intent: AI has changed daily life and study.
- diagnose: subject-verb agreement (error) + `the development of AI` over-nominalised opening (quality).
- after: `Artificial intelligence has changed how we live and study.`
- why: a direct subject and correct verb produce an error-free opening sentence (GRA); the shorter clause also removes a needless noun phrase (CC/LR).
- rule: use the actor as the subject and keep the verb directly after it.

## Producing the Polished Version

The polished essay must be demonstrably better under the selected rubric, not merely error-free:

- Apply the highest-gain upgrades from `upgrade_plan`.
- Preserve the writer's ideas, examples, and position. Do not substitute a model essay.
- Keep the same overall structure unless a task-level failure requires a fix (missing overview, missing thesis, missing content point).
- Change register, collocation, and sentence variety only where the selected standard rewards it.
- Recheck grammar in the rewritten sentences. An upgrade that introduces a new error is a net loss.
- For IELTS, keep the academic/neutral tone and avoid memorised-sounding phrases.

## Writing the Suggestion Section

Each suggestion must have:

- a title that names the move (`Support each claim with a concrete example`, not `Improve your writing`);
- a body that references the actual draft (`Your second body paragraph says "..."`);
- an English model sentence the writer can adapt;
- the rubric criterion it improves.

Avoid generic advice such as "read more", "practice grammar", "use advanced vocabulary", or "pay attention to spelling". Those do not change the next draft.

## Calibration Anchors

Use these to justify the score in `summary` or `band_evidence`:

- IELTS 6: effective command despite inaccuracies; simple and complex sentences used but flexibility limited; vocabulary adequate but not flexible.
- IELTS 7: clear progression, some flexibility and precision, awareness of style and collocation though inappropriacies occur, frequent error-free sentences.
- IELTS 8: wide resource used fluently and flexibly, precise meanings, majority of sentences error-free, well-managed cohesion.
- CET 14-point band: on topic, clear ideas, coherent text, essentially no language errors.
- CET 11-point band: on topic, clear ideas, coherent, a few language errors.
- 考研 17–20: all content points, rich structures and vocabulary, natural and fluent, effective cohesion, appropriate register.

A score is an estimate. State it as such and name the one change that would most likely move it up.
