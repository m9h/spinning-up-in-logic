# 18-Week Academic Syllabus: Primary Readings, Theoretical Commentary & Practica

Each unit comprises a **90-minute primary-source theoretical session** (close textual analysis and formal derivation) followed by a **60-minute computational practicum** utilizing automated or interactive reasoning tools matched to the formalism under investigation—tracing a continuous arc from **Classical Logic** (Weeks 1–5), through **Formalization & Metatheory** (Weeks 6–7) and **Non-Classical, Intensional & Substructural Logics** (Weeks 8–16), up to a two-week capstone on the **Curry–Howard–Lambek Correspondence** (Weeks 17–18).

---

## Part I: Classical Logic (Weeks 1–5)

### Week 1 (Unit 01): Ancient Formal Paradigms — Aristotelian Syllogistic & Stoic Dialectic
- **Primary Texts:**
  - Aristotle, *Prior Analytics*, Book I, Ch. 1–2 & 4–6 (deferring Ch. 3 on modal syllogisms to Unit 07).
  - Sextus Empiricus, *Outlines of Pyrrhonism*, Book II, §§134–167 (Chrysippus's five indemonstrables).
- **Reference Text:** *Theorem Proving in Lean 4* (optional preliminary overview; formal Lean 4 setup commences in Week 6).
- **Theoretical Commentary:**
  - Ancient logic exhibits a foundational bifurcation: Aristotle formulates a logic of **categorical terms** ("Every $A$ is $B$", "Some $A$ is $B$") mediated by a middle term, whereas the Stoics formulate a logic of **propositional connectives** ("If the first, then the second; the first; therefore the second").
  - Aristotle designates first-figure moods such as *Barbara* (`All B are C`, `All A are B` $\vdash$ `All A are C`) as "complete" (*teleios*, traditionally "perfect") syllogisms requiring no external demonstration, reducing second- and third-figure moods to the first via conversion and *reductio ad impossibile*. Chrysippus analogously posits five propositional inference schemata (Modus Ponens, Modus Tollens, negated conjunction, and two forms of Disjunctive Syllogism) as *indemonstrable* axioms.
- **Analytical Discussion Questions:**
  1. Can every Stoic indemonstrable schema be faithfully represented as an Aristotelian categorical syllogism, or conversely? What are the expressive boundaries of each formalism?
  2. Why does Sextus Empiricus, writing from a Pyrrhonian skeptical standpoint, preserve Stoic proof theory in such technical detail, and how does his critique distinguish formal *validity* from epistemic *soundness* (demonstrative non-circularity)?
  3. On what epistemic or semantic grounds are first-figure syllogisms classified as complete, and what metatheoretic role does reduction of incomplete moods play in Aristotle's system?
- **Formal Derivation & Computational Practicum ([`labs/01_aristotle_syllogisms.py`](labs/01_aristotle_syllogisms.py)):**
  - Compare *Barbara* and *Darapti* analytically under empty versus non-empty term extensions, then execute `python3 labs/01_aristotle_syllogisms.py` to evaluate all 256 categorical moods in the traditional four-figure classification (`AAA-1` through `OOO-4`), contrasting the **15 moods valid when empty term extensions are permitted** against the **9 additional existential-import moods** (*Barbari*, *Darapti*, *Celaront*, etc.) requiring non-empty extensions.
  - *Supplementary Lean formalization:* [`OptionalLean/Unit01_AristotleStoics.lean`](OptionalLean/Unit01_AristotleStoics.lean) (solutions: [`Solutions/Unit01_AristotleStoics.lean`](Solutions/Unit01_AristotleStoics.lean)).

---

### Week 2 (Unit 02): The Algebra of Logic — George Boole
- **Primary Text:** George Boole, *An Investigation of the Laws of Thought* (1854), Ch. II–III *(optional: Ch. I introductory essay)*.
- **Reference Text:** *Logic and Mechanized Reasoning*, Ch. 1–2.
- **Theoretical Commentary:**
  - Boole interprets "elective symbols" $x, y$ as selection operators partitioning classes from a discourse universe $1$ (with $0$ denoting the empty class). Intersection is represented by multiplication ($xy$), and disjoint union by addition ($x + y$, defined strictly when $xy = 0$).
  - The defining algebraic axiom of Boole's calculus is **idempotence**: $x^2 = x$ (selecting items possessing attribute $x$ twice yields the identical class). From $x^2 = x$, Boole derives $x(1 - x) = 0$ as an algebraic formulation of Aristotle's Principle of Non-Contradiction, observing that the laws of ordinary quantitative algebra hold for elective symbols precisely when restricted to the two idempotent roots $\{0, 1\}$.
  - *Scaffolding toward Capstone:* Viewed order-theoretically ($A \le B \iff A \cap B = A$), a Boolean algebra forms a *posetal* (or *thin*) deductive system: entailment records *whether* $A \le B$ holds, collapsing multiple derivations between the same propositions into a single order relation.
- **Analytical Discussion Questions:**
  1. What philosophical shift is entailed when Boole characterizes logic as an algebraic calculus of mental operations rather than an Aristotelian ontology of substance and predication?
  2. Why does imposing the idempotence law $x^2 = x$ upon standard ring operations restrict numerical interpretations exclusively to $\{0, 1\}$?
  3. Boole formulates addition as *exclusive* union ($x + y$ partially defined on disjoint classes where $xy = 0$). How does transitioning to modern *inclusive* Boolean disjunction alter the algebraic identities (such as cancellation and subtraction)?
- **Formal Derivation & Computational Practicum ([`labs/02_boole_and_sat.py`](labs/02_boole_and_sat.py)):**
  - Execute `python3 labs/02_boole_and_sat.py` to verify Boole's idempotence constraint ($x^2 = x$) and encode a Boolean class-elimination inference into DIMACS conjunctive normal form (CNF) for automated resolution via the **CaDiCaL** CDCL SAT solver.
  - *Supplementary Lean formalization:* [`OptionalLean/Unit02_Boole.lean`](OptionalLean/Unit02_Boole.lean), incorporating Lean 4 `bv_decide` verification via CaDiCaL (solutions: [`Solutions/Unit02_Boole.lean`](Solutions/Unit02_Boole.lean)).

---

### Weeks 3–4 (Unit 03): Polyadic Quantification & Sense/Reference — Gottlob Frege
- **Primary Texts:**
  - **Week 3:** Gottlob Frege, *Begriffsschrift* (1879), Preface & Part I (§§1–12).
  - **Week 4:** Gottlob Frege, "On Sense and Reference" (*Über Sinn und Bedeutung*, 1892) *(optional extensions: Begriffsschrift §§13–22 and §§23–31 on the ancestral of a relation)*.
- **Reference Text:** *Logic and Mechanized Reasoning* (first-order logic sections; *Theorem Proving in Lean 4*, Ch. 4 as optional preview).
- **Theoretical Commentary:**
  - **Week 3:** Frege replaces traditional subject–predicate decomposition ("Socrates is mortal") with mathematical **function–argument** structure ($\text{Mortal}(\text{Socrates})$) and relational predicates $R(x, y)$. Coupled with variable-binding quantifiers, this syntax resolves the problem of *multiple generality*—distinguishing $\forall x \exists y \, R(x, y)$ from $\exists y \forall x \, R(x, y)$—which defied systematic representation in Aristotelian and Boolean calculi.
  - **Week 4:** Addressing why identity statements of the form "$a = b$" convey substantive epistemic content whereas "$a = a$" is analytic, Frege distinguishes a sign's *Sinn* (sense, or mode of presentation) from its *Bedeutung* (referent). Extending compositionality to whole declarative sentences, Frege argues that a sentence's *Bedeutung* is its **truth-value** (the True or the False), while its *Sinn* is the objective **thought** (*Gedanke*) it expresses.
- **Analytical Discussion Questions:**
  1. What structural ambiguities of vernacular language motivated Frege to design a two-dimensional spatial ideography rather than adopting linear algebraic notation?
  2. How does Frege's formal distinction between the content stroke (`— A`, unasserted judgeable content) and the judgment stroke (`⊢ A`, act of assertion) anticipate modern distinctions between well-formed propositions/types and inhabited proof judgments?
  3. Under Frege's thesis that all true declarative sentences share an identical *Bedeutung* (the True), how does the distinction between *Sinn* and *Bedeutung* account for failures of *salva veritate* substitution within propositional attitude reports?
- **Formal Derivation & Computational Practicum ([`labs/03_frege_quantifiers_z3.py`](labs/03_frege_quantifiers_z3.py)):**
  - Week 3 formal exercise: transcribe three nested relational propositions into Frege's two-dimensional *Begriffsschrift* diagrams and translate them into contemporary first-order logic ($\forall, \exists$).
  - Execute `python3 labs/03_frege_quantifiers_z3.py` using **Z3** (and optional **Vampire** TPTP first-order refutation) to evaluate quantifier-alternation asymmetries ($\exists y \forall x$ versus $\forall x \exists y$) and verify extensional identity substitution, examining propositional attitude substitution from *Sense and Reference* analytically (with Russell's Barber diagonalization included as a supplementary exercise).
  - *Supplementary Lean formalization:* [`OptionalLean/Unit03_Frege.lean`](OptionalLean/Unit03_Frege.lean) (solutions: [`Solutions/Unit03_Frege.lean`](Solutions/Unit03_Frege.lean)).

---

### Week 5 (Unit 04): Truth-Functional Analysis & Tautology — Ludwig Wittgenstein
- **Primary Text:** Ludwig Wittgenstein, *Tractatus Logico-Philosophicus* (1921), Props 4.31, 4.442, 4.46–4.466, and 5.15 *(optional: 5.502 on the joint-denial operator `N`)*.
- **Theoretical Commentary:**
  - Closing the classical arc, Wittgenstein characterizes every molecular proposition in the *Tractatus* as an extensional truth-function of elementary propositions, generated uniformly by repeated application of a single joint-denial operator `N(...)` (generalized NOR, Prop. 5.502).
  - A logical **tautology** (such as $P \lor \neg P$ or $((P \to Q) \land P) \to Q$) evaluates to true across all $2^n$ truth-possibilities; precisely because it excludes no possible configuration of contingent states of affairs, it lacks empirical sense (*sinnlos*, though not *unsinnig*) and "says nothing" about the world. At the same time, the $2^n$ exponential blow-up of truth-table evaluation motivates compact syntactic proof calculi in Part II.
- **Analytical Discussion Questions:**
  1. If logical tautologies are devoid of empirical content (*Tractatus* 4.461), how does Wittgenstein account for the utility of logical transformation in mathematics and science?
  2. What philosophical significance does Wittgenstein attach to the fact that *every* truth-functional connective is definable from a single uniform operation `N(...)` rather than requiring an open-ended primitive vocabulary of logical constants?
  3. Why cannot truth-table tabulation over $2^n$ rows extend directly to decide validity in Frege's infinite-domain polyadic predicate logic?
- **Formal Derivation & Computational Practicum ([`labs/04_wittgenstein_truth_tables.py`](labs/04_wittgenstein_truth_tables.py)):**
  - Execute `python3 labs/04_wittgenstein_truth_tables.py` to compute truth-functional classifications, *Tractatus* logical probability measures (Prop. 5.15), uniform definitions of $\neg, \lor, \land, \to$ via `N(...)`, and $2^n$ complexity scaling.
  - *Supplementary Lean formalization:* [`OptionalLean/Unit04_Wittgenstein.lean`](OptionalLean/Unit04_Wittgenstein.lean), verifying functional completeness of `wNor` over `Bool` (solutions: [`Solutions/Unit04_Wittgenstein.lean`](Solutions/Unit04_Wittgenstein.lean)).

---

## Part II: Formalization & Metatheory (Weeks 6–7)

### Week 6 (Unit 05): Formal Proof Calculi & Mechanized Deduction — Gentzen & Hilbert
- **Primary Texts:**
  - Gerhard Gentzen, "Investigations into Logical Deduction" (*Untersuchungen über das logische Schließen*, 1934), §I and §II.1–5 (`NJ` and `NK`; *optional: §III on sequent structural rules and remarks on Hilbert-style equivalence*).
  - *Supplementary primary selection on formalization:* David Hilbert, "On the Infinite" (*Über das Unendliche*, 1925, selections on finitary formalization and metamathematics).
- **Reference Text:** *Theorem Proving in Lean 4*, Ch. 3 ("Propositions and Proofs").
- **Theoretical Commentary:**
  - **Hilbert's Formalization Program:** To secure mathematics against set-theoretic paradoxes without surrendering classical reasoning, Hilbert proposed formalizing mathematical theories as completely explicit symbol systems governed by mechanical rules of inference, enabling *metamathematical* proofs about proofs themselves.
  - **Gentzen's Structural Proof Theory:** Whereas Frege, Russell, and Hilbert constructed *axiomatic* calculi requiring intricate combinatory axiom instantiations (`K` and `S`) even to establish $P \to P$, Gentzen observed that actual mathematical reasoning proceeds hypothetically: assuming $P$, deriving $Q$, and discharging $P$ to conclude $P \to Q$. Gentzen systematizes deduction into paired **Introduction** and **Elimination** rules (`NJ`/`NK`) and formulates the **Sequent Calculus** (`LJ`/`LK`) making explicit the **structural rules** of *Identity* ($A \vdash A$), *Cut* (compositional chaining), *Weakening* (discarding unused assumptions), *Contraction* (duplicating assumptions), and *Exchange*.
  - *Scaffolding toward Linear Logic & Capstone:* Flagging Gentzen's structural rules here is pivotal: dropping Weakening and Contraction yields **Linear Logic** (Unit 12), while Identity, associative Cut, and Currying (`(P ∧ Q → R) ↔ (P → Q → R)`) instantiate the defining equations of **Cartesian Closed Categories** (Unit 14).
- **Analytical Discussion Questions:**
  1. What distinguishes reasoning *within* a formal calculus from Hilbert's *metamathematical* reasoning *about* a formal calculus, and how do interactive proof kernels such as Lean 4 mechanize formal verification?
  2. In what sense do Gentzen's Introduction rules constitute operational *definitions* of the logical connectives, with the corresponding Elimination rules uniquely justified by harmony (local soundness and completeness) with those introductions?
  3. Comparing Gentzen's intuitionistic calculus `NJ` and classical calculus `NK`, which specific inferential principle differentiates classical from constructive derivability?
- **Formal Derivation & Core Lean 4 Practicum I ([`LogicTutorial/Lab01_GentzenNaturalDeduction.lean`](LogicTutorial/Lab01_GentzenNaturalDeduction.lean)):**
  - Construct visual natural-deduction derivations in [The Incredible Proof Machine](https://incredible.pm/), then complete **Core Lean Lab 01** (locally or via [live.lean-lang.org](https://live.lean-lang.org/)), mapping Gentzen's Introduction and Elimination rules onto Lean 4's `intro`, `apply`, `constructor`, `cases`, `exfalso`, and `Classical.byContradiction` (solutions: [`Solutions/Unit05_GentzenNaturalDeduction.lean`](Solutions/Unit05_GentzenNaturalDeduction.lean)).

---

### Week 7 (Unit 06): Syntax, Semantics & the Metatheory of Formal Systems — Tarski & Gödel
- **Primary Text:** Alfred Tarski, "The Semantic Conception of Truth and the Foundations of Semantics" (1944), §§3–4 and 7–9. *(Supplementary technical readings: Tarski 1933, Introduction & §1; Kurt Gödel 1930/1931 overview on First-Order Completeness versus Arithmetic Incompleteness.)*
- **Reference Text:** *Logic and Mechanized Reasoning*, Ch. 3–4 (propositional and first-order syntax versus valuation semantics).
- **Theoretical Commentary:**
  - Tarski resolves semantic antinomies (such as the Liar) by enforcing a strict stratification between the **object language** (the formal calculus under study) and the **metalanguage** (the expressively richer framework in which truth and satisfaction for the object language are recursively defined).
  - **Convention T** stipulates that any materially adequate truth definition for an object language must entail all equivalences of the form *"$X$ is true if and only if $p$"*. Together with Gödel's metatheorems, Tarski's semantics crystallizes the distinction between **syntactic derivability** ($\Gamma \vdash \varphi$, proof trees) and **semantic consequence** ($\Gamma \models \varphi$, truth preservation across all models $\mathcal{M}$): first-order predicate logic is both **Sound** and **Complete** ($\Gamma \vdash \varphi \iff \Gamma \models \varphi$), whereas sufficiently rich arithmetic extensions are necessarily syntactically incomplete.
  - *Pivot to Part III:* Separating $\vdash$ from $\models$ reveals the two principal axes along which non-classical logics depart from classical logic—generalizing *model structures and truth valuations* (Units 07–10) or revising *constructive and structural rules of proof* (Units 11–12).
- **Analytical Discussion Questions:**
  1. Why does Tarski conclude that a consistent, materially adequate truth predicate cannot be formulated within a *semantically closed* language (such as unrestricted natural language) without engendering the Liar Paradox?
  2. Does Tarski's semantic conception commit one to a metaphysical correspondence theory of truth, or is it compatible with deflationary and coherence interpretations?
  3. How do Soundness ($\Gamma \vdash \varphi \implies \Gamma \models \varphi$) and Completeness ($\Gamma \models \varphi \implies \Gamma \vdash \varphi$) bridge Gentzen's syntactic proof formalization and Tarski's model theory—and why does Gödel's 1930 First-Order Completeness Theorem not contradict his 1931 First Incompleteness Theorem for Peano Arithmetic?
- **Formal Derivation & Computational Practicum ([`labs/06_tarski_models_z3.py`](labs/06_tarski_models_z3.py)):**
  - Execute `python3 labs/06_tarski_models_z3.py` to employ **Z3** for finite Tarskian countermodel synthesis—automatically constructing a three-element non-abelian monoid Cayley table $\mathcal{M}$ demonstrating semantically ($\text{Monoid} \not\models \forall x y, x \cdot y = y \cdot x$) that commutativity is independent of the monoid axioms.
  - *Supplementary Lean formalization:* [`OptionalLean/Unit06_Tarski.lean`](OptionalLean/Unit06_Tarski.lean), formalizing an inductive Hilbert calculus (`K`, `S`, `DN`) and proving semantic Soundness $\vdash \varphi \implies \models \varphi$ (solutions: [`Solutions/Unit06_Tarski.lean`](Solutions/Unit06_Tarski.lean)).

---

## Part III: Non-Classical, Intensional & Substructural Logics (Weeks 8–16)

### Weeks 8–9 (Unit 07): Modal Logic & Relational Semantics — Lewis, Barcan Marcus & Kripke
- **Primary Texts:**
  - **Week 8:** C.I. Lewis, *A Survey of Symbolic Logic* (1918), Ch. V, §I *(remainder of Ch. V optional)*; Saul Kripke, "Semantical Considerations on Modal Logic" (1963), §§1–3.
  - **Week 9:** Ruth Barcan Marcus, "Modalities and Intensional Languages" (1961), pp. 303–313 *(remainder optional)*; Saul Kripke (1963), §4.
- **Theoretical Commentary:**
  - **Week 8:** Dissatisfied with the paradoxes of truth-functional material implication (where $\neg P \vdash P \to Q$ and $Q \vdash P \to Q$), C.I. Lewis introduces intensional systems of *strict implication* ($\Box(P \to Q)$). Four decades later, Kripke provides a unified model-theoretic semantics for modal operators via relational frames $(W, R, V)$ comprising a set of **possible worlds** $W$, a binary **accessibility relation** $R \subseteq W \times W$, and a world-indexed valuation $V$. Structural constraints on $R$—reflexivity, transitivity, symmetry, and Euclideanity—correspond systematically to distinct modal axiom schemata ($\mathbf{T}, \mathbf{4}, \mathbf{B}, \mathbf{5}$).
  - **Week 9:** Extending modal operators to first-order quantification introduces foundational questions regarding *de re* modality, trans-world identity, and ontology: the **Barcan Formula** ($\forall x \Box Fx \to \Box \forall x Fx$) is valid on constant-domain Kripke frames—as well as on varying-domain frames whose domains are anti-monotonic (non-increasing) along accessibility relations—whereas Kripke (1963, §4) demonstrates how expanding domains along accessible worlds invalidate it.
- **Analytical Discussion Questions:**
  1. Do Kripke's possible worlds require ontological commitment (modal realism), or can relational frames be interpreted solely as algebraic or representational devices for analyzing counterfactual and alethic discourse?
  2. Why does reflexivity of the accessibility relation $R$ correspond precisely to the validity of $\Box P \to P$ ($\mathbf{T}$), whereas transitivity of $R$ corresponds to $\Box P \to \Box\Box P$ ($\mathbf{4}$)?
  3. What metaphysical commitments concerning contingent existence (actualism versus possibilism) are implicated in accepting or rejecting the Barcan Formula ($\forall x \Box Fx \to \Box \forall x Fx$)?
- **Formal Derivation & Computational Practicum ([`labs/07_kripke_possible_worlds.py`](labs/07_kripke_possible_worlds.py)):**
  - Execute `python3 labs/07_kripke_possible_worlds.py` to utilize **Z3** to search bounded finite frames for Kripke countermodels whenever $R$ lacks reflexivity (**T**), transitivity (**4**), or symmetry (**B**), and inspect those relational graphs interactively in [Ross Kirsling's Modal Logic Playground](https://rkirsling.github.io/modallogic/).
  - **Week 9 formal countermodel derivation:** Construct a two-world frame $W = \{w_0, w_1\}$ with $R = \{(w_0, w_1)\}$ and strictly expanding domains $D(w_0) = \{a\} \subsetneq D(w_1) = \{a, b\}$, assigning $V(F, w_1) = \{a\}$ (so $F$ holds of $a$ at $w_1$ but fails of $b$ at $w_1$). Evaluate the antecedent and consequent of the Barcan Formula at $w_0$.
  - *Supplementary Lean formalization:* [`OptionalLean/Unit07_ModalLogic.lean`](OptionalLean/Unit07_ModalLogic.lean), proving modal correspondence theorems and the constant-domain Barcan Formula (solutions: [`Solutions/Unit07_ModalLogic.lean`](Solutions/Unit07_ModalLogic.lean)).

---

### Week 10 (Unit 08): Temporal Logic — Tense, Flow of Time & Program Verification — Prior & Pnueli
- **Primary Texts:**
  - Arthur N. Prior, *Time and Modality* (1957), Ch. I–II *(optional: *Past, Present and Future*, 1967, Ch. I & III)*.
  - Amir Pnueli, "The Temporal Logic of Programs" (1977), §§1–3 *(optional: §§4–5 on axiomatic completeness)*.
- **Theoretical Commentary:**
  - **Prior's Philosophical Tense Logic:** Reinterpreting Kripke's accessibility relation as temporal precedence $(T, <)$, Arthur Prior introduces bidirectional tense modalities: future operators $\mathbf{G}$ ("it will always be") and $\mathbf{F}$ ("it will at some time be") paired with past operators $\mathbf{H}$ ("it has always been") and $\mathbf{P}$ ("it was at some time"). Because past is the exact relational converse of future, interaction laws such as $\varphi \to \mathbf{G}\mathbf{P}\varphi$ ("what is, will always have been") hold on every temporal frame, while cosmological hypotheses about time—transitivity, **density** ($\mathbf{F}\varphi \to \mathbf{FF}\varphi$), discreteness, or branching futures—correspond directly to tense axioms.
  - **Pnueli's Temporal Logic of Reactive Programs (LTL):** Twenty years after Prior, Amir Pnueli recognized that reactive and concurrent programs (operating systems, mutual-exclusion protocols) are not terminating input–output functions, but ongoing execution traces $\sigma : \mathbb{N} \to \Sigma$. Formulating **Linear Temporal Logic** ($\mathbf{X}$ *Next*, $\mathbf{G}$ *Globally*, $\mathbf{F}$ *Finally*, $\mathbf{U}$ *Until*), Pnueli expresses **Safety** invariants ($\mathbf{G}\neg(\text{crit}_0 \land \text{crit}_1)$, "nothing bad ever happens") and **Liveness** guarantees ($\mathbf{G}(\text{trying}_0 \to \mathbf{F}\,\text{crit}_0)$, "something good eventually happens"), inaugurating automated **model checking**.
- **Analytical Discussion Questions:**
  1. Why does $\mathbf{FF}\varphi \to \mathbf{F}\varphi$ correspond to *transitivity* of temporal precedence $<$, whereas its converse $\mathbf{F}\varphi \to \mathbf{FF}\varphi$ fails in discrete step-by-step computer time and requires temporal *density* ($\forall t < w, \exists v, t < v < w$)?
  2. Why are classical pre-/post-condition specifications (Hoare triples) insufficient for concurrent and reactive systems, and how does Pnueli's distinction between *safety* and *liveness* capture the correctness requirements of operating systems and distributed protocols?
  3. How does Prior's branching-time (Ockhamist / Peircean) framing of open futures anticipate the computer-science distinction between Linear Temporal Logic (**LTL**, path quantification) and Computation Tree Logic (**CTL**, explicit branching path quantifiers $\mathbf{A}/\mathbf{E}$)?
- **Formal Derivation & Computational Practicum ([`labs/08_prior_pnueli_temporal_z3.py`](labs/08_prior_pnueli_temporal_z3.py)):**
  - Execute `python3 labs/08_prior_pnueli_temporal_z3.py` to: (1) verify Prior's bidirectional interaction axiom and synthesize bounded discrete-time counterframes to $\mathbf{F}p \to \mathbf{FF}p$ using **Z3**; and (2) perform **Bounded Model Checking (BMC)** on a concurrent mutual-exclusion transition system, synthesizing a 4-step race-condition counterexample trace refuting $\mathbf{G}\neg(\text{crit}_0 \land \text{crit}_1)$ under naive flag locking while verifying safety under Peterson turn arbitration.
  - *Supplementary Lean formalization:* [`OptionalLean/Unit08_TemporalLogic.lean`](OptionalLean/Unit08_TemporalLogic.lean), formalizing Prior's `TenseFrame` and Pnueli's discrete-trace LTL (`Next`, `Globally`, `Finally`, `Until`) and proving **Pnueli's Temporal Invariance Induction Rule** (`φ 0 → G(φ → X φ) → G φ`) (solutions: [`Solutions/Unit08_TemporalLogic.lean`](Solutions/Unit08_TemporalLogic.lean)).

---

### Week 11 (Unit 09): Many-Valued Logic & Future Contingents — Aristotle & Łukasiewicz
- **Primary Texts:**
  - Aristotle, *De Interpretatione*, Ch. 9 ("Tomorrow's Sea-Battle").
  - Jan Łukasiewicz, "On Three-Valued Logic" (1920) & "On Determinism" (1922/1946).
- **Theoretical Commentary:**
  - Classical semantics presupposes **Bivalence**: every well-formed declarative sentence takes exactly one of two truth-values ($\{1, 0\}$). In *De Interpretatione* 9, Aristotle examines singular future contingent propositions ("There will be a sea-battle tomorrow"), questioning whether present determinate truth entails logical or causal fatalism.
  - Contrasting directly with Prior's *intensional/temporal* framework from Unit 08, Łukasiewicz pursues an *extensional many-valued* solution: introducing a **third truth-value** ($\frac{1}{2}$, representing objective indeterminacy or possibility) and defining truth-functional matrices for $\mathbf{Ł}_3$ over $\{1, \frac{1}{2}, 0\}$. Under $\mathbf{Ł}_3$, self-implication $P \to_{\mathbf{Ł}} P$ remains universally designated ($1$), whereas Excluded Middle ($P \lor \neg P$) and Non-Contradiction ($\neg(P \land \neg P)$) evaluate to $\frac{1}{2}$ whenever $P = \frac{1}{2}$.
- **Analytical Discussion Questions:**
  1. Compare Łukasiewicz's truth-functional $\mathbf{Ł}_3$ response to *De Interpretatione* 9 with a Prior-style branching-time semantics: does Aristotle abandon Bivalence for future contingents, or preserve $\Box(P \lor \neg P)$ while rejecting the modal distribution $\Box P \lor \Box \neg P$?
  2. What algebraic and philosophical considerations lead Łukasiewicz to define $\frac{1}{2} \to_{\mathbf{Ł}} \frac{1}{2} = 1$ in $\mathbf{Ł}_3$, in contrast to Kleene's strong three-valued matrix $\mathbf{K}_3$ where $\neg \frac{1}{2} \lor \frac{1}{2} = \frac{1}{2}$?
  3. Does introducing an indeterminate truth-value resolve the problem of logical fatalism, or does higher-order bivalence ("It is determinately true today that $P$ has value $\frac{1}{2}$") reintroduce an analogous difficulty?
- **Formal Derivation & Computational Practicum ([`labs/09_lukasiewicz_three_valued.py`](labs/09_lukasiewicz_three_valued.py)):**
  - Execute `python3 labs/09_lukasiewicz_three_valued.py` to compare the $\{1, \frac{1}{2}, 0\}$ valuation matrices of **Łukasiewicz $\mathbf{Ł}_3$** and **Kleene $\mathbf{K}_3$**, evaluating classical tautologies (Excluded Middle, Non-Contradiction, Self-Implication, and Double Negation) under indeterminate assignments.
  - *Supplementary Lean formalization:* [`OptionalLean/Unit09_Lukasiewicz.lean`](OptionalLean/Unit09_Lukasiewicz.lean) (solutions: [`Solutions/Unit09_Lukasiewicz.lean`](Solutions/Unit09_Lukasiewicz.lean)).

---

### Weeks 12–13 (Unit 10): Paraconsistent Logic & Dialetheism — Belnap & Priest
- **Primary Texts:**
  - **Week 12:** Nuel Belnap, "How a Computer Should Think" (1977) *(formal companion: "A Useful Four-Valued Logic", 1977)*.
  - **Week 13:** Graham Priest, "The Logic of Paradox" (1979), §§I–IV *(optional: §§V–VI on quantifiers and metatheory)*.
- **Theoretical Commentary:**
  - Both classical and intuitionistic calculi validate the **Principle of Explosion** (*ex falso quodlibet*: $P, \neg P \vdash Q$), whereby a single local inconsistency trivializes the consequence relation by entailing every formula of the language.
  - **Belnap** examines automated reasoning over large-scale information systems receiving uncoordinated reports from fallible sources. He formulates First-Degree Entailment ($\mathbf{FDE}$) over four epistemic values organized in truth and information bilattices: `None` (neither asserted nor denied), `T` (asserted only), `F` (denied only), and `Both` (overdetermined/contradictory input).
  - **Priest** advances a stronger metaphysical thesis (*dialetheism*): in the three-valued **Logic of Paradox** ($\mathbf{LP}$), semantic paradoxes such as Tarski's Liar are analyzed as genuine *dialetheias*—propositions simultaneously true and false (taking designated value $\mathbf{B}$). Both $\mathbf{FDE}$ and $\mathbf{LP}$ invalidate Explosion, and consequently invalidate Disjunctive Syllogism ($P \lor Q, \neg P \vdash Q$) and Modus Ponens for the material conditional ($\neg P \lor Q$).
- **Analytical Discussion Questions:**
  1. Belnap interprets `Both` *epistemically* (conflicting reports within an information state), whereas Priest interprets $\mathbf{B}$ *alethically/ontologically* (true contradictions). To what extent does formal paraconsistency remain neutral with respect to dialetheist metaphysics?
  2. As C.I. Lewis demonstrated, Explosion follows directly from Disjunction Introduction and Disjunctive Syllogism. What are the proof-theoretic consequences for ordinary mathematical and scientific reasoning if Disjunctive Syllogism ($P \lor Q, \neg P \vdash Q$) fails in the presence of inconsistent premises?
  3. Does Priest's $\mathbf{LP}$ provide a stable resolution of semantic antinomies without Tarski's metalinguistic hierarchy (Unit 06), or do strengthened "revenge" constructions ("This sentence is *exclusively* false") reinstate the paradox at the metalinguistic level?
- **Formal Derivation & Computational Practicum ([`labs/10_belnap_paraconsistent_db.py`](labs/10_belnap_paraconsistent_db.py)):**
  - Execute `python3 labs/10_belnap_paraconsistent_db.py` to model Belnap's four-valued epistemic database (`None`, `T`, `F`, `Both`), contrasting classical deductive trivialization under conflicting sensor assertions against localized inconsistency containment in $\mathbf{FDE}$ and verifying the countermodel to Disjunctive Syllogism.
  - **Week 13 formal matrix verification:** In Priest's $\mathbf{LP}$, assign $v(P) = \mathbf{B}$ (both true and false) and $v(Q) = \mathbf{F}$ (exclusively false), and verify whether Disjunctive Syllogism ($P \lor Q, \neg P \vdash Q$) preserves designated truth-values ($\{\mathbf{T}, \mathbf{B}\}$).
  - *Supplementary Lean formalization:* [`OptionalLean/Unit10_BelnapPriest.lean`](OptionalLean/Unit10_BelnapPriest.lean), formalizing Belnap $\mathbf{FDE}$ and Priest $\mathbf{LP}$ and contrasting failure of Excluded Middle in $\mathbf{FDE}$ with its validity in $\mathbf{LP}$ (solutions: [`Solutions/Unit10_BelnapPriest.lean`](Solutions/Unit10_BelnapPriest.lean)).

---

### Weeks 14–15 (Unit 11): Intuitionistic & Constructive Logic — Brouwer & Heyting
- **Primary Texts:**
  - **Week 14:** L.E.J. Brouwer, "Intuitionism and Formalism" (1912/1913).
  - **Week 15:** Arend Heyting, *Intuitionism: An Introduction* (1956), Ch. I ("Disputation", pp. 1–12; *optional reference: Ch. VII on formal intuitionistic axioms*).
- **Reference Text:** *Theorem Proving in Lean 4*, Ch. 3 & 5 (constructive `Prop` versus classical axioms).
- **Theoretical Commentary:**
  - Shifting from model/valuation modifications back to *proof-theoretic foundations*, Brouwer contends that mathematical existence consists in mental/algorithmic construction rather than formal consistency. Under the **Brouwer–Heyting–Kolmogorov (BHK)** proof interpretation, a proof of $A \to B$ is an effective construction transforming any proof of $A$ into a proof of $B$, asserting $A \lor B$ requires possessing either a proof of $A$ or a proof of $B$, and asserting $\exists x \, P(x)$ requires providing an explicit witness $a$ paired with a constructive proof of $P(a)$.
  - Consequently, **Excluded Middle** ($P \lor \neg P$) and **Double Negation Elimination** ($\neg\neg P \to P$) fail as universally valid principles, as one cannot constructively decide arbitrary open mathematical problems. Heyting's 1956 *Disputation* stages a philosophical symposium among six foundational viewpoints (*Class*, *Int*, *Form*, *Letter*, *Prag*, and *Sign*). Algebraically, intuitionistic equivalence classes form **Heyting algebras** satisfying $c \land a \le b \iff c \le (a \Rightarrow b)$, the exact posetal shadow of a **Cartesian Closed Category** (Unit 14).
  - **Type-Theoretic Realization in Lean 4:** Lean 4's foundational kernel implements intuitionistic dependent type theory: neither `P ∨ ¬P` nor `¬¬P → P` is derivable in core Lean without explicitly invoking `Classical.choice`.
- **Analytical Discussion Questions:**
  1. Should Brouwerian intuitionism be understood primarily as a revision of universal *logic*, or as an ontological thesis concerning *mathematical objects and proofs* from which logical restrictions follow?
  2. Why is the doubly negated Law of Excluded Middle, $\neg\neg(P \lor \neg P)$, constructively provable in Heyting's calculus even though $P \lor \neg P$ itself is unprovable?
  3. In Heyting's *Disputation*, what are the strongest rejoinders offered by *Class* and *Form* against *Int*—and how does the BHK shift from *truth-values* to *proof constructions* prepare the Curry–Howard–Lambek correspondence?
- **Formal Derivation & Core Lean 4 Practicum II ([`LogicTutorial/Lab02_BrouwerHeytingIntuitionism.lean`](LogicTutorial/Lab02_BrouwerHeytingIntuitionism.lean)):**
  - **Core Lean Lab 02:** Work strictly within Lean 4's constructive kernel (excluding `Classical`) to establish intuitionistically valid De Morgan equivalences, $\neg\neg(P \lor \neg P)$ (illustrating Glivenko's theorem), triple-negation reduction ($\neg\neg\neg P \to \neg P$), and the constructive deductive equivalence between universal Excluded Middle and universal Double Negation Elimination (solutions: [`Solutions/Unit11_BrouwerHeyting.lean`](Solutions/Unit11_BrouwerHeyting.lean)).

---

### Week 16 (Unit 12): Substructural & Linear Logic — Resource-Sensitive Proofs — Girard
- **Primary Texts:**
  - Jean-Yves Girard, "Linear Logic" (*Theoretical Computer Science* 50, 1987), Introduction & §1.1–1.2.
  - Philip Wadler, "A Taste of Linear Logic" (1993), §§1–3.
- **Theoretical Commentary:**
  - Returning to Gentzen's Sequent Calculus (`Unit 05`), Jean-Yves Girard examines what happens when unrestricted **Contraction** ($\Gamma, A, A \vdash B \implies \Gamma, A \vdash B$) and **Weakening** ($\Gamma \vdash B \implies \Gamma, A \vdash B$) are removed. Without implicit duplication and deletion, hypotheses cease to act as persistent platonic truths and instead behave as **consumable resources** (like currency, heap allocations, or quantum states):
    - **Linear implication** ($A \multimap B$) consumes resource $A$ *exactly once* to produce $B$.
    - Classical/intuitionistic conjunction bifurcates into **multiplicative tensor** ($A \otimes B$, possessing both $A$ and $B$ simultaneously, with unit $\mathbf{1}$) and **additive with** ($A \mathbin{\&} B$, an external choice offering *either* $A$ or $B$ on demand, but not both).
    - Girard's **exponential modality** **$!A$ ("of course $A$")** explicitly marks inexhaustible resources for which Weakening and Contraction are licensed, recovering intuitionistic implication via $(A \to B) \equiv (!A) \multimap B$.
  - *Direct Bridge to Capstone:* Factoring intuitionistic implication into resource-linear transformation ($\multimap$) plus explicit duplication ($!$) exposes why intuitionistic logic corresponds categorically to **Cartesian Closed Categories** (possessing a universal diagonal $\Delta_A : A \to A \times A$), whereas substructural resource logic corresponds to **Symmetric Monoidal Closed Categories** $(A \otimes B, \mathbf{1}, A \multimap B)$ without a universal diagonal.
- **Analytical Discussion Questions:**
  1. Why do multiplicative conjunction ($A \otimes B$) and additive conjunction ($A \mathbin{\&} B$) collapse into a single connective ($A \land B$) as soon as Gentzen's Weakening and Contraction rules are restored?
  2. How does Girard's exponential translation $(A \to B)^\circ = (!A^\circ) \multimap B^\circ$ illuminate hidden resource management inside classical and intuitionistic deduction?
  3. What computational and physical phenomena—such as affine/ownership type systems (e.g., Rust), concurrent session protocols, or the quantum No-Cloning Theorem—are faithfully captured by rejecting $A \multimap A \otimes A$?
- **Formal Derivation & Computational Practicum ([`labs/12_girard_linear_resources.py`](labs/12_girard_linear_resources.py)):**
  - Execute `python3 labs/12_girard_linear_resources.py` to run a focused dyadic sequent proof-search engine over $\{\mathbf{1}, \otimes, \mathbin{\&}, \multimap, !\}$, verifying rejection of cloning ($A \multimap A \otimes A$) and discarding ($(A \otimes B) \multimap A$), Girard's vending-machine distinction between `Coffee ⊗ Tea` and `Coffee & Tea`, and controlled duplication under `!A`.
  - *Supplementary Lean formalization:* [`OptionalLean/Unit12_LinearLogic.lean`](OptionalLean/Unit12_LinearLogic.lean), formalizing `ILL` and proving an exact **Resource-Conservation Metatheorem** establishing **No-Cloning** (`¬ MILL [A] (A ⊗ A)`) and **No-Discarding** (`¬ MILL [A, B] A`) in Multiplicative Linear Logic (solutions: [`Solutions/Unit12_LinearLogic.lean`](Solutions/Unit12_LinearLogic.lean)).

---

## Part IV: Capstone — The Curry–Howard–Lambek Correspondence (Weeks 17–18)

### Week 17 (Unit 13): Capstone I — Proofs as Programs (The Curry–Howard Correspondence)
- **Primary Texts:**
  - Philip Wadler, "Propositions as Types" (2015).
  - William A. Howard, "The Formulae-as-Types Notion of Construction" (circulated 1969; published 1980), §§1–2.
  - *(Supplementary monograph: Per Martin-Löf, "On the Meanings of the Logical Constants and the Justifications of the Logical Laws", 1983 Siena Lectures.)*
- **Reference Text:** *Theorem Proving in Lean 4*, Ch. 2–4 (dependent type theory and proof terms).
- **Theoretical Commentary:**
  - Synthesizing Gentzen's natural deduction (`Unit 05`), Brouwer–Heyting constructivism (`Unit 11`), and Alonzo Church's typed $\lambda$-calculus (1932/1940), Curry (1934), Howard (1969), and Martin-Löf (1971–1984) established an exact structural isomorphism between **intuitionistic proof theory** and **typed functional computation**:
    - Implication $A \to B$ $\iff$ Function type `A → B` ($\lambda$-abstraction & application)
    - Conjunction $A \land B$ $\iff$ Cartesian product type `A × B` (pairing & projections)
    - Disjunction $A \lor B$ $\iff$ Disjoint sum (coproduct) type `A ⊕ B` (`inl`/`inr` & pattern matching)
    - Truth $\top$ / Falsity $\bot$ $\iff$ Singleton type `Unit` / Uninhabited type `Empty`
    - Universal $\forall x : \alpha, P(x)$ $\iff$ Dependent $\Pi$-type `(x : α) → P x`
    - Existential $\exists x : \alpha, P(x)$ $\iff$ Dependent $\Sigma$-type `Sigma P` (`Σ x : α, P x`)
    - **Gentzen proof normalization (detour/cut elimination)** $\iff$ **Program evaluation ($\beta\eta$-reduction)**
- **Analytical Discussion Questions:**
  1. Wadler argues that the exact structural isomorphism between natural deduction and typed $\lambda$-calculus indicates that Curry–Howard is an objective mathematical *discovery* rather than an arbitrary engineering *convention*. How strong is his philosophical case against formalism and conventionalism?
  2. Under propositions-as-types, constructive proofs correspond to terminating functional programs, whereas classical axioms (`Classical.em`, Peirce's Law) correspond computationally to control operators such as `call/cc` (first-class continuations). What light does this computational interpretation shed on the classical–constructivist debate?
  3. Why do dependent $\Pi$- and $\Sigma$-types allow a single formal language (such as Lean 4) to express executable programs, mathematical specifications, and machine-checked proofs simultaneously?
- **Formal Derivation & Core Lean 4 Practicum III ([`LogicTutorial/Lab03_CurryHowardProofsAsPrograms.lean`](LogicTutorial/Lab03_CurryHowardProofsAsPrograms.lean)):**
  - **Core Lean Lab 03:** Formulate parallel derivations as high-level tactic scripts over `Prop` and explicit typed $\lambda$-calculus programs over `Type`—revisiting currying from Week 6 (`Lab01`) alongside the `S` combinator, product/coproduct permutations, `Empty.elim`, CPS double-negation return, and dependent $\Sigma/\Pi$ currying (solutions: [`Solutions/Unit13_CurryHoward.lean`](Solutions/Unit13_CurryHoward.lean)).

---

### Week 18 (Unit 14): Capstone II — Proofs as Morphisms (Lambek, Categorical Logic & the Rosetta Stone)
- **Primary Texts:**
  - Joachim Lambek & P. J. Scott, *Introduction to Higher-Order Categorical Logic* (1986), Part I, §§0–6 *(foundational papers: Joachim Lambek, "Deductive Systems and Categories I & II", 1968 / 1969)*.
  - John C. Baez & Mike Stay, "Physics, Topology, Logic and Computation: A Rosetta Stone" (2010), §§1–2 & §4 *(optional: §3 on cobordisms and quantum physics)*.
- **Theoretical Commentary:**
  - Joachim Lambek discovered the third pillar completing the **Curry–Howard–Lambek (CHL) correspondence**: a deductive proof system *equipped with proof equivalence* is a **category**, and intuitionistic propositional logic / simply typed $\lambda$-calculus is the internal language of **Cartesian Closed Categories (CCCs)**:

    | Proof Theory (Gentzen) | Type Theory (Church / Howard) | Category Theory (Lambek) |
    | :--- | :--- | :--- |
    | Proposition $A$ | Type `A` | Object $A \in \mathrm{Obj}(\mathcal{C})$ |
    | Proof of $A \vdash B$ | Program `f : A → B` | Morphism $f \in \mathrm{Hom}_{\mathcal{C}}(A, B)$ |
    | Hypothesis rule $A \vdash A$ | Identity `fun x => x` | Identity morphism $\mathrm{id}_A$ |
    | Cut rule ($A \vdash B, B \vdash C \Rightarrow A \vdash C$) | Composition `fun x => g (f x)` | Associative composition $g \circ f$ |
    | Truth $\top$ / Falsity $\bot$ | `PUnit` / `Empty` | Terminal object $1$ / Initial object $0$ |
    | Conjunction $A \land B$ | Product `A × B` | Categorical Product $A \times B$ ($\langle f, g\rangle, \pi_1, \pi_2$) |
    | Disjunction $A \lor B$ | Sum `A ⊕ B` | Categorical Coproduct $A + B$ ($[f, g], \iota_1, \iota_2$) |
    | Implication $A \to B$ | Function `A → B` | Exponential $B^A$ ($\mathrm{Hom}(X \times A, B) \cong \mathrm{Hom}(X, B^A)$) |
    | Proof normalization (cut/detour elimination) | $\beta\eta$-conversion | Commutative diagram equations |

  - **Unifying the 18-Week Arc:**
    1. *From Posets to Proof-Relevant Categories:* Boolean algebras (`Unit 02`), Heyting algebras (`Unit 11`), and Lean's `Prop` universe are **thin CCCs** where every hom-set $\mathrm{Hom}(A, B)$ contains at most one morphism (mere *provability*). Lifting hom-sets from truth values to rich sets of morphisms yields `TypesCCC`, where distinct proofs/programs (`id` vs. `not : Bool → Bool`) are distinguished mathematically.
    2. *The Rosetta Stone (Cartesian vs. Monoidal):* Baez & Stay demonstrate why every Cartesian Closed Category automatically validates Contraction via the universal diagonal $\Delta_A = \langle \mathrm{id}_A, \mathrm{id}_A \rangle : A \to A \times A$ and Weakening via the terminal morphism $!_A : A \to 1$. Passing from CCCs to **Symmetric Monoidal Closed Categories** $(\mathcal{C}, \otimes, I, \multimap)$ removes $\Delta_A$ and $!_A$, uniting Girard's **Linear Logic** (`Unit 12`) with linear type systems and resource-conserving computation.
- **Analytical Discussion Questions:**
  1. Why did early algebraic logic (Boole, Lindenbaum–Tarski, Heyting algebras) miss the full Curry–Howard–Lambek isomorphism by quotienting out multiple proofs of the same theorem into a thin partial order ($A \le B$)? What new mathematical invariants appear once proofs are tracked as distinct morphisms?
  2. In Lambek's categorical semantics, why does Gentzen's $\to$-Introduction / $\to$-Elimination harmony (`Lab01`) coincide precisely with the adjunction $\mathrm{Hom}(X \times A, B) \cong \mathrm{Hom}(X, B^A)$ between Cartesian product $(-\times A)$ and exponential $(-^A)$—and how does this adjunction automatically guarantee distributivity of $\land$ over $\lor$ (`A × (B ⊕ C) ≃ (A × B) ⊕ (A × C)`)?
  3. Retrospectively across all eighteen weeks—from Aristotle's *Organon* and Frege's *Begriffsschrift*, through Gentzen/Tarski formalization, Kripke/Prior/Pnueli modal-temporal semantics, Łukasiewicz/Belnap non-classical matrices, and Brouwer/Girard proof theory, up to Curry–Howard–Lambek—how has the question *"What is a valid logical consequence?"* transformed at each stage?
- **Formal Derivation & Core Lean 4 Practicum IV ([`LogicTutorial/Lab04_LambekCategoricalLogic.lean`](LogicTutorial/Lab04_LambekCategoricalLogic.lean)):**
  - **Core Lean Lab 04:** Working strictly in pure Lean 4 core (runnable locally or in [live.lean-lang.org](https://live.lean-lang.org/)), study the formal definitions of `DeductiveCategory` and `CartesianClosed`, contrast posetal `PropsCat` (`props_cat_is_thin`) against proof-relevant `TypesCat` (`types_cat_is_proof_relevant`) and `TypesCCC`, then construct abstract categorical diagonals ($\Delta_A$), product symmetries, global Modus Ponens, internalized identity morphisms, the thin Heyting instance `PropsCCC`, and product–coproduct distributivity (solutions: [`Solutions/Unit14_LambekCategoricalLogic.lean`](Solutions/Unit14_LambekCategoricalLogic.lean)).
