# Primary Sources, Scholarly Editions & Reference Monographs

This bibliography compiles open-access editions where available, standard scholarly translations, and secondary technical references across all eighteen weeks (fourteen units) of **Spinning Up in Logic**. Where twentieth-century articles remain under copyright, full bibliographic citations and archival entry points are provided.

---

## Reference Texts & Computational Toolchain

### Fedora Linux Toolchain (`mhough/scientific` COPR)
All interactive theorem-proving, SAT/SMT, and automated first-order reasoning tools utilized in this curriculum and in Avigad, Heule, and Nawrocki's *Logic and Mechanized Reasoning* are packaged natively as RPMs for Fedora Linux:
- **`lean4` (4.35.0):** System `lean`, `lake`, `leanc`, `leanchecker`, and `lake check` (dynamically linked with Fedora's `cadical` solver for `bv_decide`).
- **Pre-compiled offline Lake packages:** `lean4-batteries`, `lean4-aesop`, `lean4-plausible`, `lean4-proofwidgets`, `lean4-qq`, `lean4-importgraph`, `lean4-cli`, and `lean4-mathlib` (installed under `/usr/share/lean4/packages/`).
- **Automated reasoning & programmatic interfaces:** `lean-repl`, `python3-leanclient`, `vampire` (first-order superposition ATP), `cadical` (CDCL SAT solver), and `z3` / `python3-z3` (SMT solver).

```bash
sudo dnf copr enable mhough/scientific
sudo dnf install lean4 python3-z3 cadical vampire lean4-batteries lean4-aesop
```

### macOS Toolchain (Homebrew)
On macOS, install the Lean version manager (`elan-init`), CaDiCaL, and Z3 (including Python `z3` bindings):
```bash
brew install elan-init cadical z3
elan default leanprover/lean4:v4.35.0
```

### Browser-Based Formal Environments
- **[The Incredible Proof Machine](https://incredible.pm/)** (Joachim Breitner) — Interactive graph-based environment for Gentzen natural-deduction derivations (Unit 05, Week 6).
- **[Lean 4 Web Playground](https://live.lean-lang.org/)** — Browser execution environment supporting all four Core Lean 4 Labs without local installation.
- **[Lean Game Server](https://adam.math.hhu.de/)** — Interactive pedagogical environments for Lean 4 (*Natural Number Game* and *Logic Game*).
- **[Modal Logic Playground](https://rkirsling.github.io/modallogic/)** (Ross Kirsling) — Interactive relational-graph evaluator for Kripke possible-worlds models (Unit 07, Weeks 8–9).

### Secondary Reference Monographs

1. **Interactive Theorem Proving & Mechanized Reasoning:**
   - **Jeremy Avigad, Leonardo de Moura, Soonho Kong, & Sebastian Ullrich — *Theorem Proving in Lean 4*** (Ch. 1–5):
     - Online edition: [lean-lang.org/theorem_proving_in_lean4](https://lean-lang.org/theorem_proving_in_lean4/)
     - Source repository: [github.com/leanprover/theorem_proving_in_lean4](https://github.com/leanprover/theorem_proving_in_lean4)
   - **Jeremy Avigad, Marijn Heule, & Wojciech Nawrocki — *Logic and Mechanized Reasoning***:
     - Online edition: [avigad.github.io/lamr](https://avigad.github.io/lamr/)
     - PDF monograph: [logic_and_mechanized_reasoning.pdf](https://avigad.github.io/lamr/logic_and_mechanized_reasoning.pdf)
     - Source repository: [github.com/avigad/lamr](https://github.com/avigad/lamr)
2. **Primary-Source Anthology (Parts I–II):**
   - **Jean van Heijenoort (ed.), *From Frege to Gödel: A Source Book in Mathematical Logic, 1879–1931*** (Harvard University Press, 1967) — canonical anthology containing complete English translations of Frege's *Begriffsschrift*, Hilbert's *"On the Infinite"*, and Gödel's completeness and incompleteness papers.
3. **Non-Classical, Modal & Substructural Logic References (Part III):**
   - **Graham Priest, *An Introduction to Non-Classical Logic: From If to Is*** (2nd ed., Cambridge University Press, 2008) — comprehensive technical reference for analytic tableaux, Kripke relational semantics, tense logic, and many-valued/paraconsistent matrices.
   - **Christel Baier & Joost-Pieter Katoen, *Principles of Model Checking*** (MIT Press, 2008, Ch. 5–6) — technical reference for Pnueli's LTL, branching-time CTL, and bounded/automata-theoretic model checking.
4. **Type Theory & Categorical Logic References (Part IV):**
   - **Morten Heine Sørensen & Paweł Urzyczyn, *Lectures on the Curry–Howard Isomorphism*** (Elsevier, 2006) — definitive proof-theoretic monograph tracing intuitionistic deduction and typed $\lambda$-calculi.
   - **Joachim Lambek & P. J. Scott, *Introduction to Higher-Order Categorical Logic*** (Cambridge University Press, 1986, Part I: *"Cartesian Closed Categories and $\lambda$-Calculi"*).

---

## Part I: Classical Logic (Weeks 1–5)

### Unit 01 (Week 1) — Aristotle & Stoic Dialectic
- **Aristotle, *Prior Analytics*, Book I, Ch. 1–7** (primary assignment: Ch. 1–2, 4–6; trans. A. J. Jenkinson):
  - [MIT Internet Classics Archive — *Prior Analytics*](http://classics.mit.edu/Aristotle/prior.html)
- **Sextus Empiricus, *Outlines of Pyrrhonism*, Book II, §§134–167** (Chrysippus's five indemonstrables):
  - [Tufts Digital Library — *Outlines of Pyrrhonism* (PDF)](https://dl.tufts.edu/concern/pdfs/mp48st66j)

### Unit 02 (Week 2) — George Boole
- **George Boole, *An Investigation of the Laws of Thought* (1854), Ch. II–III** *(optional: Ch. I)*:
  - [Project Gutenberg eBook #15114](https://www.gutenberg.org/ebooks/15114) (HTML, EPUB, TXT)
  - [Internet Archive — Boole's *Laws of Thought*](https://archive.org/search.php?query=creator%3A%22Boole%2C%20George%2C%201815-1864%22)

### Unit 03 (Weeks 3–4) — Gottlob Frege
- **Gottlob Frege, *Begriffsschrift* (1879), Preface & Part I (§§1–12)**:
  - Standard print translation: Jean van Heijenoort (ed.), *From Frege to Gödel* (pp. 1–82).
  - Digital transcriptions: accessible via *The Information Philosopher* and Zenodo scholarly archives.
- **Gottlob Frege, "On Sense and Reference" (*Über Sinn und Bedeutung*, 1892)**:
  - Standard English translation in Peter Geach & Max Black (eds.), *Translations from the Philosophical Writings of Gottlob Frege*; academic teaching translations are also hosted by university philosophy departments (e.g., Max Kölbel's translation).

### Unit 04 (Week 5) — Ludwig Wittgenstein
- **Ludwig Wittgenstein, *Tractatus Logico-Philosophicus* (1921), Props 4.31, 4.442, 4.46–4.466, 5.15** *(optional: 5.502)*:
  - [Project Gutenberg eBook #5740](https://www.gutenberg.org/ebooks/5740) (Ogden/Ramsey translation)
  - [The Ludwig Wittgenstein Project](https://www.wittgensteinproject.org/)
  - [UMass Amherst Parallel Edition (Kevin C. Klement)](http://people.umass.edu/klement/tlp/) — German text aligned with both the Ogden/Ramsey and Pears/McGuinness translations.

---

## Part II: Formalization & Metatheory (Weeks 6–7)

### Unit 05 (Week 6) — Gerhard Gentzen & David Hilbert
- **Gerhard Gentzen, "Investigations into Logical Deduction" (*Untersuchungen über das logische Schließen*, 1934/1935), §I & §II.1–5** *(optional: §III on sequent structural rules)*:
  - [English translation (M. E. Szabo, 1969) via ProofSystem/Encyclopedia (GitHub PDF)](https://github.com/ProofSystem/Encyclopedia/blob/master/papers/Gentzen%201935%20-%20Investigations%20into%20Logical%20Deduction.pdf)
  - [Original German (EuDML record)](http://eudml.org/doc/168546) / [DOI: 10.1007/BF01201353](https://doi.org/10.1007/BF01201353)
- *Supplementary primary reading on formalization:* **David Hilbert, "On the Infinite" (*Über das Unendliche*, 1925/1926)**, in Jean van Heijenoort (ed.), *From Frege to Gödel* (pp. 367–392).

### Unit 06 (Week 7) — Alfred Tarski & Kurt Gödel
- **Alfred Tarski, "The Semantic Conception of Truth and the Foundations of Semantics" (1944), §§3–4, 7–9** (*Philosophy and Phenomenological Research* 4(3), 341–376):
  - [DiText HTML Transcription](http://www.ditext.com/tarski/tarski.html)
  - [CMU Philosophy Instructional PDF](https://www.andrew.cmu.edu/user/kk6c/186/Tarski%20-%20The%20Semantic%20Conception%20of%20Truth.pdf)
  - [Scholar Archive / University of Alberta PDF](https://scholar.archive.org/work/26g4mnhngbf2zj2427r7uobfui/access/pdf)
- *Supplementary technical readings:*
  - Alfred Tarski, "The Concept of Truth in Formalized Languages" (1933), Introduction & §1, in *Logic, Semantics, Metamathematics*.
  - Kurt Gödel, "The Completeness of the Axioms of the Functional Calculus of Logic" (1930) & "On Formally Undecidable Propositions of *Principia Mathematica* and Related Systems I" (1931), in van Heijenoort (ed.), *From Frege to Gödel* (pp. 582–616).

---

## Part III: Non-Classical, Intensional & Substructural Logics (Weeks 8–16)

### Unit 07 (Weeks 8–9) — C.I. Lewis, Saul Kripke & Ruth Barcan Marcus
- **C.I. Lewis, *A Survey of Symbolic Logic* (1918), Ch. V, §I** (critique of material implication and systems of strict implication):
  - [Internet Archive — *A Survey of Symbolic Logic*](https://archive.org/details/asurveyofsymboli00lewiuoft)
- **Saul Kripke, "Semantical Considerations on Modal Logic" (1963)** (*Acta Philosophica Fennica* 16, 83–94):
  - [Paper scan hosted by UNAM](https://www.filosoficas.unam.mx/~morado/Cursos/17Modal/Kripke1963.pdf); reviewed in [Journal of Symbolic Logic (Cambridge Core)](https://www.cambridge.org/core/journals/journal-of-symbolic-logic/article/saul-a-kripke-semantical-considerations-for-modal-logics-proceedings-of-a-colloquium-on-modal-and-manyvalued-logics-helsinki-2326-august-1962-acta-philosophica-fennica1963-pp-8394/S0022481200093889).
- **Ruth Barcan Marcus, "Modalities and Intensional Languages" (1961), pp. 303–313** (*Synthese* 13(4), 303–322).

### Unit 08 (Week 10) — Arthur N. Prior & Amir Pnueli
- **Arthur N. Prior, *Time and Modality* (Oxford: Clarendon Press, 1957), Ch. I–II** *(optional: *Past, Present and Future*, Oxford University Press, 1967, Ch. I & III)*.
- **Amir Pnueli, "The Temporal Logic of Programs" (1977), §§1–3** (*Proceedings of the 18th Annual IEEE Symposium on Foundations of Computer Science [FOCS]*, pp. 46–57):
  - IEEE Xplore: [DOI: 10.1109/SFCS.1977.32](https://doi.org/10.1109/SFCS.1977.32)
- *Open scholarly survey:* [Stanford Encyclopedia of Philosophy — *Temporal Logic* (Valentin Goranko & Antje Rumberg)](https://plato.stanford.edu/entries/logic-temporal/).

### Unit 09 (Week 11) — Aristotle & Jan Łukasiewicz
- **Aristotle, *De Interpretatione*, Ch. 9 ("Tomorrow's Sea-Battle")** (trans. E. M. Edghill):
  - [MIT Internet Classics Archive — *On Interpretation*](http://classics.mit.edu/Aristotle/interpretation.html)
- **Jan Łukasiewicz, "On Three-Valued Logic" (1920) & "On Determinism" (1922/1946)**:
  - Collected in L. Borkowski (ed.), *Jan Łukasiewicz: Selected Works* (North-Holland, 1970).
  - Open technical reference on $\mathbf{Ł}_3$ matrices and proof theory: [Multlog — Analytic Proof Systems for Łukasiewicz Logic Ł3 (PDF)](https://logic.at/multlog/lukasiewicz.pdf)

### Unit 10 (Weeks 12–13) — Nuel Belnap & Graham Priest
- **Nuel Belnap, "How a Computer Should Think" (1977)** (in G. Ryle, ed., *Contemporary Aspects of Philosophy*, pp. 30–56) & **"A Useful Four-Valued Logic" (1977)** (in J. M. Dunn & G. Epstein, eds., *Modern Uses of Multiple-Valued Logic*, pp. 5–37).
- **Graham Priest, "The Logic of Paradox" (1979), §§I–IV** (*Journal of Philosophical Logic* 8(1), 219–241):
  - SpringerLink: [DOI: 10.1007/BF00258428](https://doi.org/10.1007/BF00258428)

### Unit 11 (Weeks 14–15) — L.E.J. Brouwer & Arend Heyting
- **L.E.J. Brouwer, "Intuitionism and Formalism" (1912/1913)** (*Bulletin of the American Mathematical Society* 20, 81–96):
  - [AMS Bulletin Archive — DOI: 10.1090/s0002-9904-1913-02440-6](https://doi.org/10.1090/s0002-9904-1913-02440-6)
- **Arend Heyting, *Intuitionism: An Introduction* (1956 / 2nd ed. 1966)** (Ch. I "Disputation", pp. 1–12; *optional reference: Ch. VII on formal intuitionistic logic*):
  - [Internet Archive — `intuitionismintr1966heyt`](https://archive.org) (available via Open Library institutional/controlled digital lending)

### Unit 12 (Week 16) — Jean-Yves Girard & Philip Wadler
- **Jean-Yves Girard, "Linear Logic" (1987), Introduction & §1.1–1.2** (*Theoretical Computer Science* 50(1), 1–101, open-access Elsevier archive):
  - [ScienceDirect Open Archive — DOI: 10.1016/0304-3975(87)90045-4](https://doi.org/10.1016/0304-3975(87)90045-4)
- **Philip Wadler, "A Taste of Linear Logic" (1993), §§1–3** (*Mathematical Foundations of Computer Science [MFCS 1993]*, LNCS 711, pp. 185–210):
  - [Author-hosted PDF via University of Edinburgh](https://homepages.inf.ed.ac.uk/wadler/papers/lineartaste/lineartaste-revised.pdf)

---

## Part IV: Capstone — The Curry–Howard–Lambek Correspondence (Weeks 17–18)

### Unit 13 (Week 17) — Philip Wadler, William A. Howard & Per Martin-Löf
- **Philip Wadler, "Propositions as Types" (2015)** (*Communications of the ACM* 58(12), 75–84):
  - [Author-hosted PDF via University of Edinburgh](https://homepages.inf.ed.ac.uk/wadler/papers/propositions-as-types/propositions-as-types.pdf)
- **William A. Howard, "The Formulae-as-Types Notion of Construction" (circulated 1969; published 1980), §§1–2** (in J. P. Seldin & J. R. Hindley, eds., *To H. B. Curry: Essays on Combinatory Logic, Lambda Calculus and Formalism*, Academic Press, pp. 479–490).
- *Supplementary monograph:* **Per Martin-Löf, "On the Meanings of the Logical Constants and the Justifications of the Logical Laws"** (1983 Siena Lectures; *Nordic Journal of Philosophical Logic* 1(1), 11–60, 1996).

### Unit 14 (Week 18) — Joachim Lambek, P. J. Scott & John Baez / Mike Stay
- **Joachim Lambek & P. J. Scott, *Introduction to Higher-Order Categorical Logic* (1986), Part I (§§0–6: *"Cartesian Closed Categories and $\lambda$-Calculi"*)** (Cambridge Studies in Advanced Mathematics 7).
- *Foundational papers:* **Joachim Lambek, "Deductive Systems and Categories I: Syntactic Calculus and Residuated Categories" (1968)** (*Mathematical Systems Theory* 2(4), 287–318, [DOI: 10.1007/BF01703262](https://doi.org/10.1007/BF01703262)) & **"Deductive Systems and Categories II: Standard Constructions and Closed Categories" (1969)** (Lecture Notes in Mathematics 86, pp. 76–122, [DOI: 10.1007/BFb0079385](https://doi.org/10.1007/BFb0079385)).
- **John C. Baez & Mike Stay, "Physics, Topology, Logic and Computation: A Rosetta Stone" (2010), §§1–2 & §4** (in B. Coecke, ed., *New Structures for Physics*, Lecture Notes in Physics 813, pp. 95–172):
  - [arXiv Open-Access Preprint — arXiv:0903.0340](https://arxiv.org/abs/0903.0340)
