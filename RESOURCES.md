# Primary Sources, Open-Access Links & Companion Manuals

This guide collects open-access editions where available, translations, and companion grammar manuals for all 15 weeks of **Spinning Up in Logic**. Where a 20th-century paper remains under copyright, we list the exact bibliographic citation and institutional/archive entry points.

---

## Companion "Grammar Manuals" & Fedora Toolchain

### Fedora Linux Toolchain (`mhough/scientific` COPR)
All theorem-proving, SAT/SMT, and first-order ATP tools used in this curriculum and in Avigad's *Logic and Mechanized Reasoning* are packaged as native RPMs for Fedora:
- **`lean4` (4.35.0):** System `lean`, `lake`, `leanc`, `leanchecker`, and `lake check` (linked with Fedora's `cadical` SAT solver for `bv_decide`).
- **Pre-built offline Lake libraries:** `lean4-batteries`, `lean4-aesop`, `lean4-plausible`, `lean4-proofwidgets`, `lean4-qq`, `lean4-importgraph`, `lean4-cli`, `lean4-mathlib` (installed under `/usr/share/lean4/packages/`).
- **Programmatic & ATP/SMT companions:** `lean-repl`, `python3-leanclient`, `vampire` (first-order CASC ATP), `cadical` (CDCL SAT solver), and `z3` / `python3-z3` (SMT solver).

```bash
sudo dnf copr enable mhough/scientific
sudo dnf install lean4 python3-z3 cadical vampire lean4-batteries lean4-aesop
```

### Zero-Install Interactive Browser Playgrounds
- **[The Incredible Proof Machine](https://incredible.pm/)** (Joachim Breitner) — Visual drag-and-drop Gentzen natural deduction warmup for Week 6.
- **[Lean 4 Web Playground](https://live.lean-lang.org/)** — Run any of the 3 Core Lean 4 Labs in a browser with zero local setup.
- **[Lean Game Server](https://adam.math.hhu.de/)** — Interactive *Natural Number Game* and *Logic Game* in Lean 4.
- **[Modal Logic Playground](https://rkirsling.github.io/modallogic/)** (Ross Kirsling) — Interactive directed-graph canvas for Kripke possible-worlds models in Weeks 11–12.

### Companion Books (Keep Beside the Primary Texts)

1. **Lean 4 & Proof Theory:**
   - **Jeremy Avigad, Leonardo de Moura, Soonho Kong, & Sebastian Ullrich — *Theorem Proving in Lean 4*** (Ch. 1–5):
     - Web book: [lean-lang.org/theorem_proving_in_lean4](https://lean-lang.org/theorem_proving_in_lean4/)
     - Source repo: [github.com/leanprover/theorem_proving_in_lean4](https://github.com/leanprover/theorem_proving_in_lean4)
   - **Jeremy Avigad, Marijn Heule, & Wojciech Nawrocki — *Logic and Mechanized Reasoning***:
     - Web book: [avigad.github.io/lamr](https://avigad.github.io/lamr/)
     - Direct PDF: [logic_and_mechanized_reasoning.pdf](https://avigad.github.io/lamr/logic_and_mechanized_reasoning.pdf)
     - Source repo: [github.com/avigad/lamr](https://github.com/avigad/lamr)
2. **Primary-Source Anthology (Part I):**
   - **Jean van Heijenoort (ed.), *From Frege to Gödel: A Source Book in Mathematical Logic, 1879–1931*** (Harvard University Press, 1967) — the gold-standard print anthology for Frege's *Begriffsschrift* and the classical foundational papers.
3. **Non-Classical Reference Manual (Part II):**
   - **Graham Priest, *An Introduction to Non-Classical Logic: From If to Is*** (2nd ed., Cambridge University Press, 2008) — use purely as a lookup manual for tableaux, Kripke frames, and many-valued matrices.

---

## Part I: Classical Symbolic Logic (Weeks 1–7)

### Unit 01 (Week 1) — Aristotle & The Stoics
- **Aristotle, *Prior Analytics*, Book I, Ch. 1–7** (focus on Ch. 1–2, 4–6; trans. A. J. Jenkinson):
  - [MIT Internet Classics Archive — *Prior Analytics*](http://classics.mit.edu/Aristotle/prior.html)
- **Sextus Empiricus, *Outlines of Pyrrhonism*, Book II, §§134–167** (Chrysippus's five indemonstrables):
  - [Tufts Digital Library — *Outlines of Pyrrhonism* (PDF)](https://dl.tufts.edu/concern/pdfs/mp48st66j)

### Unit 02 (Week 2) — George Boole
- **George Boole, *An Investigation of the Laws of Thought* (1854), Ch. I–III**:
  - [Project Gutenberg eBook #15114](https://www.gutenberg.org/ebooks/15114) (HTML, EPUB, TXT)
  - [Internet Archive — Boole's *Laws of Thought*](https://archive.org/search.php?query=creator%3A%22Boole%2C%20George%2C%201815-1864%22)

### Unit 03 (Weeks 3–4) — Gottlob Frege
- **Gottlob Frege, *Begriffsschrift* (1879), Preface & Part I**:
  - Print standard: in Jean van Heijenoort (ed.), *From Frege to Gödel* (pp. 1–82).
  - Open digital copies: available via *The Information Philosopher* and Zenodo scholarly transcriptions.
- **Gottlob Frege, "On Sense and Reference" (*Über Sinn und Bedeutung*, 1892)**:
  - Standard English translation in Peter Geach & Max Black (eds.), *Translations from the Philosophical Writings of Gottlob Frege*; educational excerpts are also hosted by academic philosophy departments (e.g., Max Kölbel's teaching translation).

### Unit 04 (Weeks 5–6) — Wittgenstein & Gentzen
- **Ludwig Wittgenstein, *Tractatus Logico-Philosophicus* (1921), Props 4.2–5.15**:
  - [Project Gutenberg eBook #5740](https://www.gutenberg.org/ebooks/5740) (Ogden/Ramsey translation)
  - [The Ludwig Wittgenstein Project](https://www.wittgensteinproject.org/)
  - [UMass Amherst Side-by-Side Edition (Kevin C. Klement)](http://people.umass.edu/klement/tlp/) — German original alongside both Ogden/Ramsey and Pears/McGuinness translations.
- **Gerhard Gentzen, "Investigations into Logical Deduction" (*Untersuchungen über das logische Schließen*, 1934/1935), §§I–II**:
  - [English translation (M. E. Szabo, 1969) via ProofSystem/Encyclopedia (GitHub PDF)](https://github.com/ProofSystem/Encyclopedia/blob/master/papers/Gentzen%201935%20-%20Investigations%20into%20Logical%20Deduction.pdf)
  - [Original German (EuDML record)](http://eudml.org/doc/168546) / [DOI: 10.1007/BF01201353](https://doi.org/10.1007/BF01201353)

### Unit 05 (Week 7) — Alfred Tarski
- **Alfred Tarski, "The Semantic Conception of Truth and the Foundations of Semantics" (1944)** (*Philosophy and Phenomenological Research* 4(3), 341–376):
  - [DiText HTML Transcription](http://www.ditext.com/tarski/tarski.html)
  - [CMU Philosophy Instructional PDF](https://www.andrew.cmu.edu/user/kk6c/186/Tarski%20-%20The%20Semantic%20Conception%20of%20Truth.pdf)
  - [Scholar Archive / University of Alberta PDF](https://scholar.archive.org/work/26g4mnhngbf2zj2427r7uobfui/access/pdf)
- *Optional deeper reading:* Alfred Tarski, "The Concept of Truth in Formalized Languages" (1933), Introduction & §1, in *Logic, Semantics, Metamathematics*.

---

## Part II: Breaking the Classical Rules (Weeks 8–15)

### Unit 06 (Week 8) — Aristotle & Jan Łukasiewicz
- **Aristotle, *De Interpretatione*, Ch. 9 ("Tomorrow's Sea-Battle")** (trans. E. M. Edghill):
  - [MIT Internet Classics Archive — *On Interpretation*](http://classics.mit.edu/Aristotle/interpretation.html)
- **Jan Łukasiewicz, "On Three-Valued Logic" (1920) & "On Determinism" (1922/1946)**:
  - Collected in Borkowski (ed.), *Jan Łukasiewicz: Selected Works* (North-Holland, 1970).
  - Open technical reference for $\mathbf{Ł}_3$ matrices: [Multlog — Analytic Proof Systems for Łukasiewicz Logic Ł3 (PDF)](https://logic.at/multlog/lukasiewicz.pdf)

### Unit 07 (Weeks 9–10) — L.E.J. Brouwer & Arend Heyting
- **L.E.J. Brouwer, "Intuitionism and Formalism" (1912/1913)** (*Bulletin of the AMS* 20, 81–96):
  - [AMS Bulletin Archive — DOI: 10.1090/s0002-9904-1913-02440-6](https://doi.org/10.1090/s0002-9904-1913-02440-6)
- **Arend Heyting, *Intuitionism: An Introduction* (1956 / 2nd ed. 1966)** (Ch. I "Disputation" dialogue + Ch. VII on logic):
  - [Internet Archive — `intuitionismintr1966heyt`](https://archive.org) (borrow via Open Library lending)

### Unit 08 (Weeks 11–12) — C.I. Lewis, Saul Kripke, & Ruth Barcan Marcus
- **C.I. Lewis, *A Survey of Symbolic Logic* (1918), Ch. V** (critique of material implication):
  - [Internet Archive — *A Survey of Symbolic Logic*](https://archive.org/details/asurveyofsymboli00lewiuoft)
- **Saul Kripke, "Semantical Considerations on Modal Logic" (1963)** (*Acta Philosophica Fennica* 16, 83–94):
  - [Paper scan hosted by UNAM](https://www.filosoficas.unam.mx/~morado/Cursos/17Modal/Kripke1963.pdf); reviewed in [Journal of Symbolic Logic (Cambridge Core)](https://www.cambridge.org/core/journals/journal-of-symbolic-logic/article/saul-a-kripke-semantical-considerations-for-modal-logics-proceedings-of-a-colloquium-on-modal-and-manyvalued-logics-helsinki-2326-august-1962-acta-philosophica-fennica1963-pp-8394/S0022481200093889).
- **Ruth Barcan Marcus, "Modalities and Intensional Languages" (1961)** (*Synthese* 13(4), 303–322).

### Unit 09 (Weeks 13–14) — Nuel Belnap & Graham Priest
- **Nuel Belnap, "How a Computer Should Think" (1977)** (in G. Ryle, ed., *Contemporary Aspects of Philosophy*, pp. 30–56) & **"A Useful Four-Valued Logic" (1977)** (in Dunn & Epstein, eds., *Modern Uses of Multiple-Valued Logic*, pp. 5–37).
- **Graham Priest, "The Logic of Paradox" (1979)** (*Journal of Philosophical Logic* 8(1), 219–241):
  - SpringerLink: `DOI:10.1007/BF00258428`

### Unit 10 (Week 15) — Philip Wadler & Per Martin-Löf
- **Philip Wadler, "Propositions as Types" (2015)** (*Communications of the ACM* 58(12), 75–84):
  - [Direct PDF via Philip Wadler's Edinburgh Homepage](https://homepages.inf.ed.ac.uk/wadler/papers/propositions-as-types/propositions-as-types.pdf)
- *Optional deeper reading:* **Per Martin-Löf, "On the Meanings of the Logical Constants and the Justifications of the Logical Laws"** (1983 Siena Lectures; *Nordic Journal of Philosophical Logic* 1(1), 11–60, 1996).
