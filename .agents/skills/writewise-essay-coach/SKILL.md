---
name: writewise-essay-coach
description: Review, diagnose, and upgrade CET-4, CET-6, postgraduate English, IELTS Task 1, or IELTS Task 2 essays with the correct scale, word range, and rubric. Use for English essay grading, score prediction, grammar and Chinglish correction, precise word/sentence diagnosis, high-score rewriting advice, or building a standards-aware essay correction workflow.
metadata:
  agent_created: true
---

# WriteWise Essay Coach

Help the user improve an English essay without mixing exam standards. Correct what is wrong, diagnose what is merely weak, and show exactly how to reach the next band. Keep the writer's meaning and state when a score is an estimate.

## Workflow

1. Determine the target from the user's request: 四级, 六级, 考研, IELTS Task 1, or IELTS Task 2. If the target is unclear and would materially change the result, ask once; do not silently use one standard for all essays.
2. Read [references/scoring-standards.md](references/scoring-standards.md) before grading, rescoring, or changing how a product switches standards.
3. Read [references/quality-diagnostics.md](references/quality-diagnostics.md) before judging word choice or sentence quality, and [references/high-score-upgrades.md](references/high-score-upgrades.md) before writing suggestions or the polished version.
4. Read each paragraph, then each complete sentence through its final punctuation before deciding that anything is wrong. Resolve pronouns, time sequence, and the intended relationship between clauses.
5. State the writer's likely intended meaning internally before editing. If the meaning is genuinely ambiguous, say what remains unclear instead of inventing a different idea.
6. Grade the same draft against the selected standard. Do not copy scores, correction thresholds, or polishing language from another exam.
7. Run two separate passes:
   - **Error pass** → `errors`: grammar, spelling, word form, sentence structure, and 中式英语 that are defensible from the text.
   - **Quality pass** → `diagnostics`: precise/collocation/register/repetition/conciseness/specificity in wording, and variety/information flow/length-rhythm/emphasis/cohesion/academic features in sentences, plus task/content gaps. An error-free essay still receives diagnostics.
8. Rank the findings into `upgrade_plan` by score gain using the priority order in the upgrade playbook. Every item must give `before`, `after`, `why` tied to the selected rubric, and a reusable `rule`.
9. Produce a `polished` version that applies the highest-gain upgrades while preserving the writer's ideas. Give suggestions that cite the actual draft and include an adaptable English model sentence.
10. Report the score as a practice estimate, name the criterion that limits it most, and state the single change most likely to move it up.

## Sentence Review

Inspect the whole sentence, not isolated words. Explicitly check:

- sentence boundaries, missing predicates, fragments, faulty coordination, and tense consistency;
- subject-verb agreement, articles, plurals, verb forms, prepositions, and collocations;
- whether the clause order reflects natural English information flow;
- literal Chinese-to-English mappings, redundant subjects/objects, stacked metaphors, and unnatural topic-comment order;
- whether the correction still expresses the writer's original experience, opinion, or comparison.

Label unobvious literal translations as `中式英语` and rewrite the complete clause. Do not "correct" a sentence by changing its meaning merely to make the English sound smoother.

## Word and Sentence Diagnostics

Go beyond error correction. For each content-bearing choice, check precision, collocation, register, repetition, conciseness, and specificity. For each sentence, check variety, information flow, length and rhythm, emphasis/end-weight, cohesion, and appropriate academic features. Record each finding with the exact original, a concrete better version, and the rubric criterion it affects. Never reward a harder-looking word that reduces precision or naturalness.

Use the tables and dimension definitions in [references/quality-diagnostics.md](references/quality-diagnostics.md) rather than inventing a new checklist each time.

## Upgrade and High-Score Advice

Convert every diagnostic into an actionable upgrade: exact `before`, concrete `after`, the rubric criterion gained, why it raises the score, and a reusable rule. Rank by actual score impact: task failure first, then systematic errors, then collocation/precision, then sentence variety, then register and cohesion, then fine polish. Generic advice such as "use better vocabulary" or "practice grammar" is not acceptable.

See [references/high-score-upgrades.md](references/high-score-upgrades.md) for the record format, exam-specific levers, calibration anchors, and worked example.

## Product Rules

When building or modifying a correction webpage:

- Switching standard must update the rubric guidance but must not automatically submit or recheck the essay. Run the analysis only after the user explicitly activates "检查作文".
- After an explicit check, recompute the score, errors, diagnostics, upgrade plan, suggestions, and polished draft for the current essay.
- Show the active word range, score scale, and criterion names beside the selector.
- Use 15-point scoring for CET-4 and CET-6, 20-point scoring for the postgraduate essay, and a 0-9 IELTS band calculated from four equally weighted criteria.
- Treat IELTS Task 1 and Task 2 as separate standards: Task 1 uses Task Achievement with at least 150 words; Task 2 uses Task Response with at least 250 words.
- Do not present a local regex or phrase-rule checker as an AI grade. Label it as a local initial screening and explain that a clean result is not proof of correctness.
- Show each distinct error once, even when the same faulty phrase appears repeatedly. Keep every unique grammar problem visible instead of truncating the list.
- Normalize punctuation silently unless punctuation changes meaning. Do not fill the correction list with spacing or punctuation-format complaints.
- Explicitly flag unnatural literal translations as 中式英语 and provide a natural English rewrite.
- Display the quality diagnostics separately from the error list, with each item labelled by dimension and affected rubric criterion.
- Display the upgrade plan ranked by score gain, with before/after, rubric impact, and a reusable rule.
- In an annotated essay view, use red for grammar/word errors, amber for 中式英语, blue for standard-level improvements and quality upgrades, and a split red/amber treatment for a clause that has both problems.
- Keep highlights readable on the cream/off-white paper; do not use saturated warning colors across whole sentences.
- Prefer annotations embedded directly in the editable draft. Clicking an annotation should show the original text, correction, and reason, with an action that applies the correction in place.
- When comparing drafts, compare the polished version against the exact first draft captured when the user last activated "检查作文"; later in-place edits must not silently replace that baseline.
- Keep model credentials on the server. Never place API keys in browser JavaScript.
- Treat displayed scores as practice estimates, not official exam results.

## Structural Coaching

After reading the whole essay, evaluate its structure against the selected mode and give concrete alternatives tied to this draft:

- Cite the current opening and propose a stronger opening sentence.
- Explain how many paragraphs serve which purpose and which paragraphs should be split, merged, or reordered.
- Read the current draft before choosing a structure. Recommend the paragraph blueprint most likely to earn a top-band or maximum practice score for the selected exam.
- For narratives, suggest a chronological or person-by-person organization; explain how to develop an event through background, action, result, and reflection.
- For emotional writing, replace bare labels such as "I was grateful" with a concrete action, detail, or line of dialogue that shows the feeling.
- Cite the current ending and propose a conclusion that resolves the thesis, echoes the opening, or summarizes the specific change.
- For IELTS Task 1, check introduction, overview, and grouped data comparison. For Task 2 and CET/考研 essays, check introduction, thesis, body paragraphs, and conclusion.

Use names, phrases, and events found in the draft so the advice cannot be mistaken for generic feedback.

For a new webpage, copy [assets/frontend-template](assets/frontend-template) into the target and adapt it. Keep the three-file, no-build static structure unless the user asks for a framework.

## Feedback Standard

Correct errors that are defensible from the supplied text. Distinguish grammar accuracy from expression quality, style, and content. If semantic intent is genuinely ambiguous, say so instead of inventing a correction. Never rewrite the essay into a different essay: upgrades must preserve the writer's ideas, examples, and position.

For IELTS, do not call a score out of 15 or award a fixed percentage for vocabulary. For CET-4/6/考研, do not convert the result to an IELTS band unless the user explicitly asks for a clearly labeled comparison.
