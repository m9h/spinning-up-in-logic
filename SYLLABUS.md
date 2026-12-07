# Full 15-Week Syllabus: Reading Notes, Seminar Questions & Practicum

Each week is structured as a **90-minute primary-source seminar** (primary text + chalkboard) followed by a **60-minute computational practicum** using the tool best suited to that era's logical machinery—building from Python finite-set & SAT/SMT solvers (`cadical`, `z3`) in Weeks 1–5 up to a focused **3-lab Core Lean 4 arc** in Weeks 6, 9–10, and 15.

---

## Part I: The Birth of Classical Symbolic Logic (Weeks 1–7)

### Week 1 (Unit 01): Ancient Foundations — Aristotle & The Stoics
- **Primary Texts:**
  - Aristotle, *Prior Analytics*, Book I, Ch. 1–2 & 4–6 (save Ch. 3 on modal syllogisms for Week 11).
  - Sextus Empiricus, *Outlines of Pyrrhonism*, Book II, §§134–167 (Chrysippus's five indemonstrables).
- **Companion Manual:** *Theorem Proving in Lean 4* (optional preview; Lean setup is in Week 6).
- **Reading Notes:**
  - Notice the fundamental structural divide: Aristotle's logic is a logic of **terms** ("Every $A$ is $B$", "Some $A$ is $B$") bound together by a middle term. The Stoics' logic is a logic of **propositions** ("If the first, then the second; the first; therefore the second").
  - Aristotle takes *Barbara* (`All B are C`, `All A are B` $\vdash$ `All A are C`) as a "perfect" syllogism needing no further proof. Chrysippus takes five propositional rules (Modus Ponens, Modus Tollens, negated conjunction, Disjunctive Syllogism I & II) as *indemonstrable* axioms.
- **Seminar Questions:**
  1. Can every Stoic indemonstrable be translated into an Aristotelian syllogism, or vice versa? Where does each system run out of expressive power?
  2. Why does Sextus Empiricus (a Skeptic!) preserve Stoic logic so carefully—and what is his objection to *valid* vs. *sound* ("true") arguments?
  3. In what sense is a "perfect" syllogism self-evident, and why do we need *reduction* of imperfect syllogisms at all?
- **Chalkboard & Computational Practicum ([`labs/01_aristotle_syllogisms.py`](labs/01_aristotle_syllogisms.py)):**
  - Run `python3 labs/01_aristotle_syllogisms.py` to compare Barbara and Darapti by hand, then inspect the 256 moods in the traditional four-figure scheme (`AAA-1` through `OOO-4`) and compare the **15 unconditionally valid moods** against the **9 existential-import moods** (*Barbari*, *Darapti*, *Celaront*) that require non-empty Aristotelian terms.
  - *Optional Lean bonus:* [`OptionalLean/Unit01_AristotleStoics.lean`](OptionalLean/Unit01_AristotleStoics.lean).

---

### Week 2 (Unit 02): Algebraizing Thought — George Boole
- **Primary Text:** George Boole, *An Investigation of the Laws of Thought* (1854), Ch. II–III *(optional: Ch. I introductory essay)*.
- **Companion Manual:** *Logic and Mechanized Reasoning* (Ch. 1–2).
- **Reading Notes:**
  - Boole treats elective symbols $x, y$ as operators selecting classes from a universe $1$ (with $0$ as Nothing). Conjunction is multiplication ($xy$); exclusive disjunction is addition ($x + y$ when disjoint).
  - The philosophical bombshell is **Idempotence**: $x^2 = x$ ("white things that are white are white"). Boole observes that $x(1 - x) = 0$ is literally Aristotle's Law of Non-Contradiction—and that ordinary arithmetic fails $x^2 = x$ except for $0$ and $1$!
- **Seminar Questions:**
  1. What does Boole mean by calling logic "the mathematics of the human intellect" rather than the science of being?
  2. Why does $x^2 = x$ force the algebra of thought to collapse onto $\{0, 1\}$?
  3. Boole uses *exclusive* or ($x + y$ only when $xy = 0$). What breaks in his algebra if we use *inclusive* or?
- **Chalkboard & Computational Practicum ([`labs/02_boole_and_sat.py`](labs/02_boole_and_sat.py)):**
  - Run `python3 labs/02_boole_and_sat.py` to see Boole's idempotence equation ($x^2 = x$) force values onto $\{0, 1\}$, then compile a Boole-style class elimination puzzle into DIMACS CNF and solve it with the **CaDiCaL** CDCL SAT solver.
  - *Optional Lean bonus:* [`OptionalLean/Unit02_Boole.lean`](OptionalLean/Unit02_Boole.lean) (includes Lean 4.35 `bv_decide` + CaDiCaL).

---

### Weeks 3–4 (Unit 03): Quantifiers & Function-Argument Structure — Gottlob Frege
- **Primary Texts:**
  - **Week 3:** Gottlob Frege, *Begriffsschrift* (1879), Preface & Part I (§§1–12).
  - **Week 4:** Gottlob Frege, "On Sense and Reference" (*Über Sinn und Bedeutung*, 1892) (optional: *Begriffsschrift* §§13–22 and §§23–31 on the ancestral).
- **Companion Manual:** *Logic and Mechanized Reasoning* (first-order logic sections; *Theorem Proving in Lean 4*, Ch. 4 is optional preview).
- **Reading Notes:**
  - **Week 3:** Frege's masterstroke is replacing subject-predicate grammar ("Socrates is mortal") with mathematical **function-argument** structure ($\text{Mortal}(\text{Socrates})$). This immediately unlocks *multiple generality* ($\forall x \exists y \, R(x, y)$ vs. $\exists y \forall x \, R(x, y)$)—something neither Aristotle nor Boole could express cleanly.
  - **Week 4:** Why does "$a = b$" carry cognitive value while "$a = a$" is trivial? Frege splits meaning into *Sinn* (Sense: mode of presentation) and *Bedeutung* (Reference: the object itself)—and argues that the *Bedeutung* of a whole declarative sentence is its **Truth Value** (the True or the False).
- **Seminar Questions:**
  1. Why did Frege invent a two-dimensional notation instead of using linear strings, and what did he think ordinary language hides?
  2. How does Frege's distinction between *judgeable content* (`— A`) and *judgment* (`⊢ A`) anticipate the modern distinction between a formula and an asserted theorem?
  3. If the *Bedeutung* of a sentence is just the True or the False, why don't all true sentences mean the same thing?
- **Chalkboard & Computational Practicum ([`labs/03_frege_quantifiers_z3.py`](labs/03_frege_quantifiers_z3.py)):**
  - Week 3 chalkboard: draw 3 propositions in Frege's 2D tree notation, then translate them into modern $\forall / \exists$ formulas.
  - Run `python3 labs/03_frege_quantifiers_z3.py` using **Z3** (and optional **Vampire** TPTP) to test quantifier-order asymmetries (`∃y ∀x` vs. `∀x ∃y`), check extensional substitution. Discuss substitution in belief reports from *Sense and Reference* separately. The Barber puzzle is optional.
  - *Optional Lean bonus:* [`OptionalLean/Unit03_Frege.lean`](OptionalLean/Unit03_Frege.lean).

---

### Weeks 5–6 (Unit 04): Truth Tables & Natural Deduction — Wittgenstein & Gentzen
- **Primary Texts:**
  - **Week 5 (first half):** Ludwig Wittgenstein, *Tractatus Logico-Philosophicus* (1921), Props 4.31, 4.442, 4.46–4.466, and 5.15 *(optional: 5.502 on the N-operator)*.
  - **Week 5 (second half) & Week 6:** Gerhard Gentzen, "Investigations into Logical Deduction" (1934), §I and §II.1–5 (`NJ` and `NK`; *optional: Hilbert-equivalence remarks*).
- **Companion Manual:** *Theorem Proving in Lean 4*, Ch. 3 ("Propositions and Proofs").
- **Reading Notes:**
  - **Wittgenstein:** A tautology ($P \lor \neg P$) is true in every row of the truth table—and therefore "says nothing" about the world (it has zero empirical content). Contradictions say nothing for the opposite reason.
  - **Gentzen:** Frege and Russell built *axiomatic* systems (Hilbert-style) where proving $P \to P$ takes five clever substitutions. Gentzen noticed that mathematicians actually reason by *assuming* $P$ temporarily, deriving $Q$, and concluding $P \to Q$ ($\to$-Introduction). Every connective gets a **Introduction** rule (how to build it) and an **Elimination** rule (how to use it).
- **Seminar Questions:**
  1. If tautologies "say nothing" (*Tractatus* 4.461), in what sense is logic informative at all?
  2. Why does Gentzen say the Introduction rules *define* the meaning of the logical constants, while the Elimination rules are consequences of them?
  3. Look at Gentzen's two systems: `NJ` (intuitionistic) and `NK` (classical). What *single* rule separates them?
- **Chalkboard & Computational Practicum:**
  - **Week 5 (Wittgenstein — [`labs/04a_wittgenstein_truth_tables.py`](labs/04a_wittgenstein_truth_tables.py)):** Generate *Tractatus* truth tables, logical probabilities (5.15), and `N(...)` definitions (5.502)—and watch the $2^n$ row count explode at $n = 100$.
  - **Week 6 (Gentzen — INTRO TO LEAN 4, [`LogicTutorial/Lab01_GentzenNaturalDeduction.lean`](LogicTutorial/Lab01_GentzenNaturalDeduction.lean)):** Spend 10 minutes wiring visual Gentzen proof blocks in [The Incredible Proof Machine](https://incredible.pm/), then open **Core Lean Lab 01** (locally or at [live.lean-lang.org](https://live.lean-lang.org/)) to map Gentzen's Intro/Elim rules directly onto `intro`, `apply`, `constructor`, `cases`, `exfalso`, and `Classical.byContradiction`.

---

### Week 7 (Unit 05): Syntax vs. Semantics — Alfred Tarski
- **Primary Text:** Alfred Tarski, "The Semantic Conception of Truth and the Foundations of Semantics" (1944), §§3–4 and 7–9. *(Optional deeper reading: "The Concept of Truth in Formalized Languages", 1933, Intro & §1.)*
- **Companion Manual:** *Logic and Mechanized Reasoning*, Ch. 3–4 (syntax vs. valuation semantics).
- **Reading Notes:**
  - Tarski distinguishes **object language** (the formal language we are studying) from **metalanguage** (the richer language in which we talk *about* it).
  - **Convention T:** `"Snow is white" is true iff snow is white.` This gives us the split between **syntactic provability** ($\Gamma \vdash \varphi$, manipulating symbols by Gentzen's rules) and **semantic truth** ($\Gamma \models \varphi$, holding in every model/valuation).
- **Seminar Questions:**
  1. Why does Tarski insist that "true" cannot be defined inside a *semantically closed* language like English without generating the Liar Paradox?
  2. Is Tarski's Convention T a *philosophical theory* of truth (correspondence, coherence, deflationism), or is it neutral among them?
  3. What is the difference between a sentence being *provable* ($\vdash \varphi$) and being *true in a model* ($\mathcal{M} \models \varphi$)?
- **Chalkboard & Computational Practicum ([`labs/05_tarski_models_z3.py`](labs/05_tarski_models_z3.py)):**
  - Run `python3 labs/05_tarski_models_z3.py` to use **Z3** as a finite Tarskian model/countermodel synthesizer—automatically constructing a 3-element non-commutative monoid Cayley table $\mathcal{M}$ that proves commutativity is unprovable from the monoid axioms.
  - *Optional Lean bonus:* [`OptionalLean/Unit05_Tarski.lean`](OptionalLean/Unit05_Tarski.lean) (proving Soundness $\vdash \varphi \implies \models \varphi$).

---

## Part II: Breaking the Classical Rules (Weeks 8–15)

### Week 8 (Unit 06): Many-Valued Logic & Future Contingents — Aristotle & Łukasiewicz
- **Primary Texts:**
  - Aristotle, *De Interpretatione*, Ch. 9 ("Tomorrow's Sea-Battle").
  - Jan Łukasiewicz, "On Three-Valued Logic" (1920) & "On Determinism" (1922/1946).
- **Reading Notes:**
  - Classical logic assumes **Bivalence** (every proposition is either $T$ or $F$). Aristotle worries: if "There will be a sea-battle tomorrow" is *already* true today, then tomorrow's battle is necessary—fatalism!
  - Łukasiewicz invents a **third truth value** ($\frac{1}{2}$, *indeterminate / possible*) and defines the truth tables for $\mathbf{Ł}_3$ ($\neg, \land, \lor, \to$). Notice what happens to $P \lor \neg P$ when $P = \frac{1}{2}$!
- **Seminar Questions:**
  1. Does Aristotle himself reject Bivalence in *De Interpretatione* 9, or does he distinguish between $\Box(P \lor \neg P)$ and $\Box P \lor \Box \neg P$?
  2. In Łukasiewicz's $\mathbf{Ł}_3$, why is $\frac{1}{2} \to \frac{1}{2}$ equal to $T$ ($1$), while $\frac{1}{2} \lor \neg \frac{1}{2}$ is only $\frac{1}{2}$?
  3. Does a third truth value actually rescue human freedom, or does it just push determinism up to "it is determined that $P$ has value $\frac{1}{2}$"?
- **Chalkboard & Computational Practicum ([`labs/06_lukasiewicz_three_valued.py`](labs/06_lukasiewicz_three_valued.py)):**
  - Run `python3 labs/06_lukasiewicz_three_valued.py` to compare the $\{1, \frac{1}{2}, 0\}$ matrices of **Łukasiewicz $\mathbf{Ł}_3$** and **Kleene $\mathbf{K}_3$**, watching $P \lor \neg P$ drop to $\frac{1}{2}$ on tomorrow's sea-battle while $P \to_{\mathbf{Ł}} P$ stays $1$.
  - *Optional Lean bonus:* [`OptionalLean/Unit06_Lukasiewicz.lean`](OptionalLean/Unit06_Lukasiewicz.lean).

---

### Weeks 9–10 (Unit 07): Intuitionistic / Constructive Logic — Brouwer & Heyting
- **Primary Texts:**
  - **Week 9:** L.E.J. Brouwer, "Intuitionism and Formalism" (1912/1913).
  - **Week 10:** Arend Heyting, *Intuitionism: An Introduction* (1956), Ch. I ("Disputation", pp. 1–12; *optional reference: Ch. VII on formal intuitionistic axioms*).
- **Companion Manual:** *Theorem Proving in Lean 4*, Ch. 3 & 5 (constructive `Prop` vs. `Classical`).
- **Reading Notes:**
  - Brouwer argues that mathematics is a *mental construction*, not a game of marks on paper. Saying "there exists an $x$ with property $P$" is meaningless unless you can *construct* $x$.
  - Therefore, **Excluded Middle** ($P \lor \neg P$) and **Double Negation Elimination** ($\neg\neg P \to P$) are rejected as general laws. Heyting's 1956 *Disputation* is a literal dialogue between *Class*, *Int*, *Form*, *Letter*, *Prag*, and *Sign*—ideal for a primary-source seminar.
  - **The Lean 4 Click:** Lean's core logic *is* intuitionistic! You never get `P ∨ ¬P` or `¬¬P → P` unless you explicitly import `Classical.em` or `Classical.byContradiction`.
- **Seminar Questions:**
  1. Is intuitionism a restriction on *logic*, or a claim about what mathematical *objects* are?
  2. Why can an intuitionist still prove $\neg\neg(P \lor \neg P)$ even though they refuse to assert $P \lor \neg P$?
  3. In Heyting's *Disputation*, who gets the better of the argument between *Class* and *Int*?
- **Chalkboard & Core Lean 4 Practicum ([`LogicTutorial/Lab02_BrouwerHeytingIntuitionism.lean`](LogicTutorial/Lab02_BrouwerHeytingIntuitionism.lean)):**
  - **Core Lean Lab 02:** Experience why Lean's core kernel *is* constructive logic! Prove the intuitionistically valid De Morgan laws, $\neg\neg(P \lor \neg P)$, and triple-negation collapse ($\neg\neg\neg P \to \neg P$) **without** `Classical`, then prove constructively that `LEM` ($\forall A, A \lor \neg A$) and `DNE` ($\forall A, \neg\neg A \to A$) are equivalent.

---

### Weeks 11–12 (Unit 08): Modal Logic & Possible Worlds — Lewis, Marcus, & Kripke
- **Primary Texts:**
  - **Week 11:** C.I. Lewis, *A Survey of Symbolic Logic* (1918), Ch. V, §I *(rest of Ch. V optional)* + Saul Kripke, "Semantical Considerations on Modal Logic" (1963), §§1–3.
  - **Week 12:** Ruth Barcan Marcus, "Modalities and Intensional Languages" (1961), pp. 303–313 *(rest optional)* + Kripke (1963), §4.
- **Reading Notes:**
  - **Week 11:** Classical material implication ($P \to Q$) makes "If the moon is made of cheese, then $2+2=4$" true. Lewis introduces strict implication ($\Box(P \to Q)$). Kripke gives $\Box$ and $\Diamond$ a crystal-clear semantics: a triple $(W, R, V)$ of **possible worlds** $W$, an **accessibility relation** $R$, and a valuation $V$. Different properties of $R$ (reflexive, transitive, symmetric) correspond to different modal axioms ($\mathbf{T}, \mathbf{S4}, \mathbf{S5}$)!
  - **Week 12:** Moving from *propositional* to *quantified* modal logic raises deep metaphysical puzzles: Does $\forall x \Box Fx \to \Box \forall x Fx$ (the Barcan Formula) hold? It holds with constant domains. Under standard varying-domain semantics it also holds when the domains decrease along accessibility arrows.
- **Seminar Questions:**
  1. Are Kripke's "possible worlds" real universes, useful mathematical fictions, or ways this world *could have been*?
  2. Why does the axiom $\Box P \to P$ ($\mathbf{T}$) correspond to $R$ being reflexive, while $\Box P \to \Box\Box P$ ($\mathbf{4}$) corresponds to $R$ being transitive?
  3. What metaphysical assumptions are hidden inside the Barcan Formula ($\forall x \Box Fx \to \Box \forall x Fx$)?
- **Chalkboard & Computational Practicum ([`labs/08_kripke_possible_worlds.py`](labs/08_kripke_possible_worlds.py)):**
  - Run `python3 labs/08_kripke_possible_worlds.py` to have **Z3** find small Kripke countermodels whenever $R$ lacks reflexivity (**T**), transitivity (**4**), or symmetry (**B**)—then draw those countermodels interactively in [Ross Kirsling's Modal Logic Playground](https://rkirsling.github.io/modallogic/).
  - **Week 12 chalkboard:** Draw two worlds with one arrow from the first to the second. Give the second world one additional individual. Make F true of every individual from the first world at the second, and false of the newcomer. Evaluate both sides of the Barcan Formula at the first world.
  - *Optional Lean bonus:* [`OptionalLean/Unit08_ModalLogic.lean`](OptionalLean/Unit08_ModalLogic.lean) (including the constant-domain Barcan Formula).

---

### Weeks 13–14 (Unit 09): Paraconsistent Logic & Dialetheism — Belnap & Priest
- **Primary Texts:**
  - **Week 13:** Nuel Belnap, "How a Computer Should Think" (1977) *(companion: "A Useful Four-Valued Logic", 1977)*.
  - **Week 14:** Graham Priest, "The Logic of Paradox" (1979), §§I–IV *(optional: §§V–VI on quantifiers and metatheory)*.
- **Reading Notes:**
  - In classical (and intuitionistic!) logic, **Explosion** (*ex falso quodlibet*: $P \land \neg P \vdash Q$) holds: one contradiction infects the entire database and proves every sentence.
  - **Belnap** asks: how should a computer reason when two sensors feed it contradictory data ($T$ and $F$)? He introduces four epistemic states: `None` (neither), `T`, `F`, and `Both` (told both).
  - **Priest** goes further metaphysically: in **LP** (Logic of Paradox), a proposition can be *both true and false* (a *dialetheia*, such as the Liar sentence). Both systems drop Explosion; Priest also drops Modus Ponens for the material conditional!
- **Seminar Questions:**
  1. Belnap's `Both` is *epistemic* ("the database was told both $T$ and $F$"); Priest's `Both` is *ontological* ("some contradictions are actually true"). Can we keep the math while rejecting Priest's metaphysics?
  2. If we drop Explosion ($P \land \neg P \vdash Q$), why do we also lose Disjunctive Syllogism ($P \lor Q, \neg P \vdash Q$)? Can we live without Disjunctive Syllogism?
  3. Does Priest's **LP** actually solve the Liar Paradox, or does it just generate a "Revenge Liar" ("This sentence is *only* false")?
- **Chalkboard & Computational Practicum ([`labs/09_belnap_paraconsistent_db.py`](labs/09_belnap_paraconsistent_db.py)):**
  - Run `python3 labs/09_belnap_paraconsistent_db.py` to simulate Belnap's 1977 contradictory sensor database (`None`, `T`, `F`, `Both`), watching a classical engine suffer total Explosion while Belnap's $\mathbf{FDE}$ quarantines the contradiction—and showing why Disjunctive Syllogism fails on `Both`.
  - **Week 14 chalkboard:** In LP let P be both true and false and Q false only. Check whether Disjunctive Syllogism preserves designated values.
  - *Optional Lean bonus:* [`OptionalLean/Unit09_BelnapPriest.lean`](OptionalLean/Unit09_BelnapPriest.lean) (comparing Belnap $\mathbf{FDE}$ and Priest $\mathbf{LP}$).

---

### Week 15 (Unit 10): Capstone — Proofs Are Programs
- **Primary Text:** Philip Wadler, "Propositions as Types" (2015). *(Optional deeper reading: Per Martin-Löf, "On the Meanings of the Logical Constants and the Justifications of the Logical Laws", 1983.)*
- **Companion Manual:** *Theorem Proving in Lean 4*, Ch. 2 & 3 (dependent type theory & proof terms).
- **Reading Notes:**
  - Wadler tells the astonishing story of how two completely independent traditions—**Gentzen's** natural deduction (1934) and **Church's** lambda calculus (1932/1936)—turned out to be the *exact same mathematical object* (the **Curry-Howard correspondence**):
    - Proposition $A \to B$ $\iff$ Function type `A → B`
    - Proposition $A \land B$ $\iff$ Product / Pair type `A × B`
    - Proposition $A \lor B$ $\iff$ Sum / Either type `A ⊕ B`
    - Truth $\top$ $\iff$ Unit type `Unit`
    - Falsity $\bot$ $\iff$ Empty type `Empty`
    - A **proof** of $A$ $\iff$ A **program** of type $A$!
- **Seminar Questions:**
  1. Wadler calls Curry-Howard a *discovery*, not an *invention* (like a universal law of nature). Do you buy that?
  2. If proofs are programs, what *program* corresponds to `Classical.em` (Excluded Middle) or `byContradiction`?
  3. Looking back over 15 weeks: did formalizing philosophy in Lean 4 clarify the philosophical arguments, or did it leave something essential behind?
- **Chalkboard & Core Lean 4 Practicum ([`LogicTutorial/Lab03_CurryHowardProofsAsPrograms.lean`](LogicTutorial/Lab03_CurryHowardProofsAsPrograms.lean)):**
  - **Core Lean Lab 03:** Write side-by-side **tactic proofs** (`intro`, `apply`, `constructor`, `cases`) and **raw lambda-calculus programs** (`fun x => ...`, `Prod`, `Sum`, `Empty.elim`)—revisiting currying from the Gentzen lab as a tactic proof, a proof term, and an executable function.
