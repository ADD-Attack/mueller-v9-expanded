# Proof list: 20261201-producer-mueller-next

## Bar 1
Proof: REPORT.md Part 1 tables the routes searched beyond arXiv, web and code hosts (INSPIRE-HEP full text, titles and forward citations; Semantic Scholar; OpenAlex search and forward citations; Crossref; zbMATH Open; HAL; Internet Archive; full text of 21 candidate papers), with what each returned and a log line range per row. It also names the routes not searched and why. The internal two-mass note exists as a file in the ticket folder and is marked internal.
Where: REPORT.md:19-42, NOTE-two-mass.md:1-3, NOTE-two-mass.md:68-70
Negative: failure case "a search claimed with no source list": every search route in the Part 1 table has its own row naming the route, the queries, what it returned and the log lines; routes not searched are listed with the reason (REPORT.md:23-36, REPORT.md:38).
Count: 12 route rows in the Part 1 table (INSPIRE-HEP full text, titles, forward citations, keyword first pass; Semantic Scholar; OpenAlex search; OpenAlex forward citations; Crossref; zbMATH Open; HAL; Internet Archive; full text of candidate papers), each with a "What it returned" cell and a "Where" log cite.
Count-receipt: bfcbecdde59c0a37
Command: bash -c 'awk '"'"'NR>19 && /^\| Source \(beyond/{t=1;next} t && /^\|---/{next} t && /^\| /{n++; print $0 > "/dev/stderr"; next} t && !/^\|/{exit} END{print n}'"'"' REPORT.md 2>/dev/null'
Output:
12
End-output

## Bar 2
Proof: REPORT.md Part 2 gives the certified ball-arithmetic (python-flint arb) results for the Bach–Weyl solution: controls, table A (circle point, blocked rapidities with enclosures) and table B (type-D ring brackets with enclosures), each row citing its run log. Predictions were frozen first in PREREG.md (sha in PREREG.sha). Every log was re-run from the final scripts (./logs/run_all_bw.status).
Where: REPORT.md:44-92, PREREG.md:1-27, logs/bw_controls.log, logs/bw_circle_1000.log, logs/bw_typeD_100.log, ./logs/run_all_bw.status
Negative: failure case "a result with no enclosure or log": every Part 2 result row gives the ball enclosure and the run log line it comes from (REPORT.md:62-66, REPORT.md:74-78, REPORT.md:86-90).

## Bar 3
Proof: ./lean/MuellerGauss.lean proves the Gauss equation for any 4-metric and any T = const slice (`gauss_equation`, `gauss_equation_K`), its flat-slice consequence D = cof K (`flat_slice_D_eq_cof`), and the instance for every metric of Mueller's form, the report's metrics (`pg_D_eq_cof`). The kernel build exited 0 with no errors (lean-capped, 3000 MB, 420 s). `#print axioms` for all 16 audited declarations gives only [propext, Classical.choice, Quot.sound]. REPORT.md Part 3 gives the file:line of each theorem, the build log, and the first build's one failed step and its fix.
Where: ./lean/MuellerGauss.lean:203, ./lean/MuellerGauss.lean:219, ./lean/MuellerGauss.lean:266, ./lean/MuellerGauss.lean:331, ./lean/MuellerGauss.lean:373-388, logs/lean_MuellerGauss.log:12-36, REPORT.md:94-118
Negative: failure case "a sorry left in the proof": the source has no sorry, admit or axiom (grep finds none), and no declaration in the build log depends on sorryAx (logs/lean_MuellerGauss.log:12-27).

## Bar 4
Proof: every plain-words item in REPORT.md ends with a Source line, and the tables cite file:line per row. Results are labelled PROVEN (Lean), COMPUTED (certified), COMPUTED (floating point, not certified), TEXTBOOK, CONJECTURE and SEARCH RESULT in a separate section.
Where: REPORT.md:3-12, REPORT.md:120-128
Negative: failure case "an unsourced claim": each plain-words item ends with a Source line, and table rows cite file:line (REPORT.md:6, REPORT.md:8, REPORT.md:10, REPORT.md:120-128).
No-count-reason: "claim" is not a mechanically countable unit (a claim can span table cells, sentences and list items); the check is the citation on each plain-words item, table row and labelled result line, which the checker reads directly.
