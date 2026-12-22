# MATH 1215 — Intermediate Algebra (Clark/Anfinson)

Board notes, quizzes, midterms and study guides. Every folder has one
`.sty` file that holds all of the layout; the `.tex` files hold content only.
Same structure as the CCDM 114N repo.

| Folder | Style file | Files |
|---|---|---|
| `Lectures/Chapter N/` | `math1215lecture.sty` (one copy per chapter folder) | `Section N.M.tex`, one per textbook section; `Chapter 6 Review.tex` |
| `Quizzes/` | `math1215quiz.sty` | `Quiz 1.tex` … `Quiz 7.tex` |
| `Midterms/` | `math1215exam.sty` | `Midterm 1/2.tex` and their retakes |
| `Reviews/` | `math1215review.sty` | Midterm 1, Midterm 2 and Final study guides |

## Switching versions

Every version is a package option on the `\usepackage` line, and every file
lists its options in the comments right above that line. Nothing else in a
file needs to change.

- **Lectures:** `tablet`, `nosolutions`, `nopatter`, `camera`
  (= nosolutions + nopatter), `novideo`.
  Example: `\usepackage[tablet,camera]{math1215lecture}`
- **Quizzes / Midterms:** default is the answer key; add `student` for the
  student copy. Quizzes also have `makeup` (the Date / Time Limit / Notes box
  for the testing center). Midterm retakes use `retake`.
- **Study guides:** default is the answer key; `student`, `camera`, `nomap`,
  `nopatter`, `tablet`.

`camera` copies hide answers as white text, which select-all can recover, so
never post one. Post `student` copies.

## Quiz and midterm headers

| | Left | Middle (page 1 only) | Right |
|---|---|---|---|
| Header | Course | Calculator: Scientific / Graphing / No | Page n of N |
| Footer | Date | Time Allowed | Sections (quizzes) or Chapters (midterms) |

Set them at the top of each file: `\quizdate`, `\quiztime`, `\quizsections`,
`\quizpoints`, or `\examdate`, `\examtime`, `\examchapters`, `\exampoints`.

## Lecture files

Each section file has the same parts: a front matter page (pacing plan,
colors key, cut list — dropped by `nopatter`), the numbered segments, and
the purple video extras at the end (dropped by `novideo`). Examples are
numbered within the section (Example 4.2.3), so a reference to another
section's example stays unambiguous. In Fall 2026 the chapters were taught
in the order 1, 2, 3, 7, 8, 4, 5, 6.

`Lectures/math1215lecture.sty` is the master copy. After editing it, run
`sh Lectures/sync-sty.sh` to copy it into every chapter folder (each
chapter keeps its own copy so files compile from their own folder,
Overleaf included).
