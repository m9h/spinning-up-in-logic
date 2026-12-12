# 15-Week Academic Syllabus: Primary Readings, Theoretical Commentary & Practica

Each weekly unit comprises a **90-minute primary-source theoretical session** (textual analysis and formal derivation) followed by a **60-minute computational practicum** utilizing automated or interactive reasoning tools suited to the formalism of that period—progressing from finite-domain evaluation and SAT/SMT decision procedures (`cadical`, `z3`) in Weeks 1–5 to a **three-part Core Lean 4 sequence** in Weeks 6, 9–10, and 15.

---

## Part I: Foundations of Classical Symbolic Logic (Weeks 1–7)

### Week 1 (Unit 01): Ancient Formal Paradigms — Aristotelian Syllogistic & Stoic Dialectic
- **Primary Texts:**
  - Aristotle, *Prior Analytics*, Book I, Ch. 1–2 & 4–6 (deferring Ch. 3 on modal syllogisms to Week 11).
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
  - *Supplementary Lean formalization:* [`OptionalLean/Unit01_AristotleStoics.lean`](OptionalLean/Unit01_AristotleStoics.lean).

---

### Week 2 (Unit 02): The Algebra of Logic — George Boole
- **Primary Text:** George Boole, *An Investigation of the Laws of Thought* (1854), Ch. II–III *(optional: Ch. I introductory essay)*.
- **Reference Text:** *Logic and Mechanized Reasoning*, Ch. 1–2.
- **Theoretical Commentary:**
  - Boole interprets "elective symbols" $x, y$ as selection operators partitioning classes from a discourse universe $1$ (with $0$ denoting the empty class). Intersection is represented by multiplication ($xy$), and disjoint union by addition ($x + y$, defined strictly when $xy = 0$).
  - The defining algebraic axiom of Boole's calculus is **idempotence**: $x^2 = x$ (selecting items possessing attribute $x$ twice yields the identical class). From $x^2 = x$, Boole derives $x(1 - x) = 0$ as an algebraic formulation of Aristotle's Principle of Non-Contradiction, observing that the laws of ordinary quantitative algebra hold for elective symbols precisely when restricted to the two idempotent roots $\{0, 1\}$.
- **Analytical Discussion Questions:**
  1. What philosophical shift is entailed when Boole characterizes logic as an algebraic calculus of mental operations rather than an Aristotelian ontology of substance and predication?
  2. Why does imposing the idempotence law $x^2 = x$ upon standard ring operations restrict numerical interpretations exclusively to $\{0, 1\}$?
  3. Boole formulates addition as *exclusive* union ($x + y$ partially defined on disjoint classes where $xy = 0$). How does transitioning to modern *inclusive* Boolean disjunction alter the algebraic identities (such as cancellation and subtraction)?
- **Formal Derivation & Computational Practicum ([`labs/02_boole_and_sat.py`](labs/02_boole_and_sat.py)):**
  - Execute `python3 labs/02_boole_and_sat.py` to verify Boole's idempotence constraint ($x^2 = x$) and encode a Boolean class-elimination inference into DIMACS conjunctive normal form (CNF) for automated resolution via the **CaDiCaL** CDCL SAT solver.
  - *Supplementary Lean formalization:* [`OptionalLean/Unit02_Boole.lean`](OptionalLean/Unit02_Boole.lean) (incorporating Lean 4.35 `bv_decide` verification via CaDiCaL).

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
  2. How does Frege's formal distinction between the content stroke (`— A`, unasserted judgeable content) and the judgment stroke (`⊢ A`, act of assertion) anticipate modern distinctions between well-formed formulas and derivable sequents?
  3. Under Frege's thesis that all true declarative sentences share an identical *Bedeutung* (the True), how does the distinction between *Sinn* and *Bedeutung* account for failures of *salva veritate* substitution within propositional attitude reports?
- **Formal Derivation & Computational Practicum ([`labs/03_frege_quantifiers_z3.py`](labs/03_frege_quantifiers_z3.py)):**
  - Week 3 formal exercise: transcribe three nested relational propositions into Frege's two-dimensional *Begriffsschrift* diagrams and translate them into contemporary first-order logic ($\forall, \exists$).
  - Execute `python3 labs/03_frege_quantifiers_z3.py` using **Z3** (and optional **Vampire** TPTP first-order refutation) to evaluate quantifier-alternation asymmetries ($\exists y \forall x$ versus $\forall x \exists y$) and verify extensional identity substitution, examining propositional attitude substitution from *Sense and Reference* analytically (with Russell's Barber diagonalization included as a supplementary exercise).
  - *Supplementary Lean formalization:* [`OptionalLean/Unit03_Frege.lean`](OptionalLean/Unit03_Frege.lean).

---

### Weeks 5–6 (Unit 04): Truth-Functional Analysis & Natural Deduction — Wittgenstein & Gentzen
- **Primary Texts:**
  - **Week 5 (first half):** Ludwig Wittgenstein, *Tractatus Logico-Philosophicus* (1921), Props 4.31, 4.442, 4.46–4.466, and 5.15 *(optional: 5.502 on the joint-denial operator `N`)*.
  - **Week 5 (second half) & Week 6:** Gerhard Gentzen, "Investigations into Logical Deduction" (1934), §I and §II.1–5 (`NJ` and `NK`; *optional: remarks on equivalence with Hilbert-style calculi*).
- **Reference Text:** *Theorem Proving in Lean 4*, Ch. 3 ("Propositions and Proofs").
- **Theoretical Commentary:**
  - **Wittgenstein:** In the *Tractatus*, every molecular proposition is a truth-function of elementary propositions. A tautology (such as $P \lor \neg P$) evaluates to true across all truth-possibilities; precisely because it excludes no possible configuration of states of affairs, it lacks empirical sense (*sinnlos*, though not *unsinnig*) and "says nothing" about the contingent world.
  - **Gentzen:** Whereas Frege, Russell, and Hilbert constructed *axiomatic* calculi requiring intricate axiom instantiations even to establish $P \to P$, Gentzen observed that mathematical proofs proceed through hypothetical reasoning: temporarily discharging an assumption $P$ after deriving $Q$ to conclude $P \to Q$ ($\to$-Introduction). Gentzen systematizes deduction into paired **Introduction** rules (specifying canonical verification conditions for each connective) and **Elimination** rules (specifying licit consequences derivable from them).
- **Analytical Discussion Questions:**
  1. If logical tautologies are devoid of empirical content (*Tractatus* 4.461), how does Wittgenstein account for the utility of logical transformation in mathematics and science?
  2. In what sense do Gentzen's Introduction rules constitute operational *definitions* of the logical connectives, with the corresponding Elimination rules uniquely justified by harmony with those introductions?
  3. Comparing Gentzen's intuitionistic calculus `NJ` and classical calculus `NK`, which specific inferential principle differentiates classical from constructive derivability?
- **Formal Derivation & Computational Practicum:**
  - **Week 5 (Wittgenstein — [`labs/04a_wittgenstein_truth_tables.py`](labs/04a_wittgenstein_truth_tables.py)):** Compute truth-functional classifications, *Tractatus* logical probability measures (Prop. 5.15), and uniform definitions via Wittgenstein's joint-denial operator `N(...)` (Prop. 5.502), while examining the $2^n$ exponential scaling of truth-table evaluation.
  - **Week 6 (Gentzen — Core Lean 4 Practicum I, [`LogicTutorial/Lab01_GentzenNaturalDeduction.lean`](LogicTutorial/Lab01_GentzenNaturalDeduction.lean)):** Construct visual natural-deduction derivations in [The Incredible Proof Machine](https://incredible.pm/), then complete **Core Lean Lab 01** (locally or via [live.lean-lang.org](https://live.lean-lang.org/)), mapping Gentzen's Introduction and Elimination rules onto Lean 4's `intro`, `apply`, `constructor`, `cases`, `exfalso`, and `Classical.byContradiction`.

---

### Week 7 (Unit 05): Syntax, Semantics & Metatheory — Alfred Tarski
- **Primary Text:** Alfred Tarski, "The Semantic Conception of Truth and the Foundations of Semantics" (1944), §§3–4 and 7–9. *(Supplementary technical reading: "The Concept of Truth in Formalized Languages", 1933, Introduction & §1.)*
- **Reference Text:** *Logic and Mechanized Reasoning*, Ch. 3–4 (propositional and first-order syntax versus valuation semantics).
- **Theoretical Commentary:**
  - Tarski resolves semantic antinomies by enforcing a strict stratification between the **object language** (the formal language under investigation) and the **metalanguage** (the expressively richer language in which truth and satisfaction for the object language are defined).
  - **Convention T** stipulates that any materially adequate definition of truth for an object language must entail all biconditionals of the form: *"$X$ is true if and only if $p$"*, where $X$ is a metalinguistic structural-descriptive name of the sentence $p$. This framework establishes the foundational metatheoretic distinction between **syntactic derivability** ($\Gamma \vdash \varphi$, proof-theoretic deduction) and **semantic consequence** ($\Gamma \models \varphi$, truth preservation across all models/interpretations $\mathcal{M}$).
- **Analytical Discussion Questions:**
  1. Why does Tarski conclude that a consistent, materially adequate truth predicate cannot be formulated within a *semantically closed* language (such as unrestricted natural language) without engendering the Liar Paradox?
  2. Does Tarski's semantic conception commit one to a metaphysical correspondence theory of truth, or is it compatible with deflationary and coherence interpretations?
  3. How do Soundness ($\Gamma \vdash \varphi \implies \Gamma \models \varphi$) and Completeness ($\Gamma \models \varphi \implies \Gamma \vdash \varphi$) bridge Gentzen's proof theory and Tarski's model theory?
- **Formal Derivation & Computational Practicum ([`labs/05_tarski_models_z3.py`](labs/05_tarski_models_z3.py)):**
  - Execute `python3 labs/05_tarski_models_z3.py` to employ **Z3** for finite Tarskian model synthesis—automatically constructing a three-element non-abelian monoid Cayley table $\mathcal{M}$ demonstrating semantically ($\text{Monoid} \not\models \forall x y, x \cdot y = y \cdot x$) that commutativity is independent of the monoid axioms.
  - *Supplementary Lean formalization:* [`OptionalLean/Unit05_Tarski.lean`](OptionalLean/Unit05_Tarski.lean) (formalizing an inductive Hilbert calculus and proving semantic Soundness $\vdash \varphi \implies \models \varphi$).

---

## Part II: Non-Classical & Constructive Logics (Weeks 8–15)

### Week 8 (Unit 06): Many-Valued Logic & Future Contingents — Aristotle & Łukasiewicz
- **Primary Texts:**
  - Aristotle, *De Interpretatione*, Ch. 9 ("Tomorrow's Sea-Battle").
  - Jan Łukasiewicz, "On Three-Valued Logic" (1920) & "On Determinism" (1922/1946).
- **Theoretical Commentary:**
  - Classical semantics presupposes **Bivalence**: every well-formed declarative sentence takes exactly one of two truth-values ($\{1, 0\}$). In *De Interpretatione* 9, Aristotle examines singular future contingent propositions ("There will be a sea-battle tomorrow"), questioning whether present determinate truth entails logical or causal fatalism.
  - Motivated by indeterminism, Łukasiewicz introduces a **third truth-value** ($\frac{1}{2}$, representing objective indeterminacy or possibility) and defines truth-functional matrices for $\mathbf{Ł}_3$ over $\{1, \frac{1}{2}, 0\}$. Under these valuations, $P \to_{\mathbf{Ł}} P$ remains universally designated ($1$), whereas the Law of Excluded Middle ($P \lor \neg P$) evaluates to $\frac{1}{2}$ whenever $P = \frac{1}{2}$.
- **Analytical Discussion Questions:**
  1. Does Aristotle in *De Interpretatione* 9 abandon the Principle of Bivalence for future contingents, or does he preserve Excluded Middle $\Box(P \lor \neg P)$ while rejecting the modal distribution $\Box P \lor \Box \neg P$?
  2. What algebraic and philosophical considerations lead Łukasiewicz to define $\frac{1}{2} \to_{\mathbf{Ł}} \frac{1}{2} = 1$ in $\mathbf{Ł}_3$, in contrast to Kleene's strong three-valued matrix $\mathbf{K}_3$ where $\neg \frac{1}{2} \lor \frac{1}{2} = \frac{1}{2}$?
  3. Does introducing an indeterminate truth-value resolve the problem of logical fatalism, or does higher-order bivalence ("It is determinately true today that $P$ has value $\frac{1}{2}$") reintroduce an analogous difficulty?
- **Formal Derivation & Computational Practicum ([`labs/06_lukasiewicz_three_valued.py`](labs/06_lukasiewicz_three_valued.py)):**
  - Execute `python3 labs/06_lukasiewicz_three_valued.py` to compare the $\{1, \frac{1}{2}, 0\}$ valuation matrices of **Łukasiewicz $\mathbf{Ł}_3$** and **Kleene $\mathbf{K}_3$**, evaluating classical tautologies (Excluded Middle, Non-Contradiction, Self-Implication, and Double Negation) under indeterminate assignments.
  - *Supplementary Lean formalization:* [`OptionalLean/Unit06_Lukasiewicz.lean`](OptionalLean/Unit06_Lukasiewicz.lean).

---

### Weeks 9–10 (Unit 07): Intuitionistic & Constructive Logic — Brouwer & Heyting
- **Primary Texts:**
  - **Week 9:** L.E.J. Brouwer, "Intuitionism and Formalism" (1912/1913).
  - **Week 10:** Arend Heyting, *Intuitionism: An Introduction* (1956), Ch. I ("Disputation", pp. 1–12; *optional reference: Ch. VII on formal intuitionistic axioms*).
- **Reference Text:** *Theorem Proving in Lean 4*, Ch. 3 & 5 (constructive `Prop` versus classical axioms).
- **Theoretical Commentary:**
  - Brouwer contends that mathematical existence consists in mental construction rather than the formal consistency of axiomatic symbol systems. Under the **Brouwer–Heyting–Kolmogorov (BHK)** proof interpretation, asserting $\exists x \, P(x)$ requires providing an explicit witness $a$ together with a constructive proof of $P(a)$, and asserting $P \lor Q$ requires possessing either a proof of $P$ or a proof of $Q$.
  - Consequently, **Excluded Middle** ($P \lor \neg P$) and **Double Negation Elimination** ($\neg\neg P \to P$) fail as universally valid principles, as one cannot constructively decide arbitrary open mathematical problems. Heyting's 1956 *Disputation* stages a philosophical symposium among six foundational viewpoints (*Class*, *Int*, *Form*, *Letter*, *Prag*, and *Sign*) articulating the debate over non-constructive existence proofs.
  - **Type-Theoretic Realization in Lean 4:** Lean 4's foundational kernel implements intuitionistic dependent type theory. Neither `P ∨ ¬P` nor `¬¬P → P` is derivable in core Lean without explicitly invoking the axiom `Classical.choice` (via `Classical.em` or `Classical.byContradiction`).
- **Analytical Discussion Questions:**
  1. Should Brouwerian intuitionism be understood primarily as a revision of universal *logic*, or as an ontological thesis concerning the nature of *mathematical objects* from which logical restrictions follow secondarily?
  2. Why is the doubly negated Law of Excluded Middle, $\neg\neg(P \lor \neg P)$, constructively provable in Heyting's calculus even though $P \lor \neg P$ itself is unprovable?
  3. In Heyting's *Disputation*, what are the strongest rejoinders offered by the classical mathematician (*Class*) and formalist (*Form*) against the intuitionist (*Int*) critique of non-constructive existence theorems?
- **Formal Derivation & Core Lean 4 Practicum II ([`LogicTutorial/Lab02_BrouwerHeytingIntuitionism.lean`](LogicTutorial/Lab02_BrouwerHeytingIntuitionism.lean)):**
  - **Core Lean Lab 02:** Work strictly within Lean 4's constructive kernel (excluding `Classical`) to establish intuitionistically valid De Morgan equivalences, $\neg\neg(P \lor \neg P)$ (illustrating Glivenko's theorem), and triple-negation reduction ($\neg\neg\neg P \to \neg P$), concluding with a constructive proof that universal Excluded Middle ($\forall A, A \lor \neg A$) and universal Double Negation Elimination ($\forall A, \neg\neg A \to A$) are deductively equivalent.

---

### Weeks 11–12 (Unit 08): Modal Logic & Relational Semantics — Lewis, Marcus & Kripke
- **Primary Texts:**
  - **Week 11:** C.I. Lewis, *A Survey of Symbolic Logic* (1918), Ch. V, §I *(remainder of Ch. V optional)*; Saul Kripke, "Semantical Considerations on Modal Logic" (1963), §§1–3.
  - **Week 12:** Ruth Barcan Marcus, "Modalities and Intensional Languages" (1961), pp. 303–313 *(remainder optional)*; Saul Kripke (1963), §4.
- **Theoretical Commentary:**
  - **Week 11:** Dissatisfied with the paradoxes of truth-functional material implication (where $\neg P \vdash P \to Q$ and $Q \vdash P \to Q$), C.I. Lewis introduces intensional systems of *strict implication* ($\Box(P \to Q)$). Four decades later, Kripke provides a unified model-theoretic semantics for modal operators via relational frames $(W, R, V)$ comprising a set of **possible worlds** $W$, a binary **accessibility relation** $R \subseteq W \times W$, and a world-indexed valuation $V$. Structural constraints on $R$—reflexivity, transitivity, symmetry, and Euclideanity—correspond systematically to distinct modal axiom schemata ($\mathbf{T}, \mathbf{4}, \mathbf{B}, \mathbf{5}$).
  - **Week 12:** Extending modal operators to first-order quantification introduces foundational questions regarding *de re* modality, trans-world identity, and ontology: the **Barcan Formula** ($\forall x \Box Fx \to \Box \forall x Fx$) is valid on constant-domain Kripke frames—as well as on varying-domain frames whose domains are anti-monotonic (non-increasing) along accessibility relations—whereas Kripke (1963, §4) demonstrates how expanding domains along accessible worlds invalidate it.
- **Analytical Discussion Questions:**
  1. Do Kripke's possible worlds require ontological commitment (modal realism), or can relational frames be interpreted solely as algebraic or representational devices for analyzing counterfactual and alethic discourse?
  2. Why does reflexivity of the accessibility relation $R$ correspond precisely to the validity of $\Box P \to P$ ($\mathbf{T}$), whereas transitivity of $R$ corresponds to $\Box P \to \Box\Box P$ ($\mathbf{4}$)?
  3. What metaphysical commitments concerning contingent existence (actualism versus possibilism) are implicated in accepting or rejecting the Barcan Formula ($\forall x \Box Fx \to \Box \forall x Fx$)?
- **Formal Derivation & Computational Practicum ([`labs/08_kripke_possible_worlds.py`](labs/08_kripke_possible_worlds.py)):**
  - Execute `python3 labs/08_kripke_possible_worlds.py` to utilize **Z3** to search bounded finite frames for Kripke countermodels whenever $R$ lacks reflexivity (**T**), transitivity (**4**), or symmetry (**B**), and inspect those relational graphs interactively in [Ross Kirsling's Modal Logic Playground](https://rkirsling.github.io/modallogic/).
  - **Week 12 formal countermodel derivation:** Construct a two-world frame $W = \{w_0, w_1\}$ with $R = \{(w_0, w_1)\}$ and strictly expanding domains $D(w_0) = \{a\} \subsetneq D(w_1) = \{a, b\}$, assigning $V(F, w_1) = \{a\}$ (so $F$ holds of $a$ at $w_1$ but fails of $b$ at $w_1$). Evaluate the antecedent and consequent of the Barcan Formula at $w_0$.
  - *Supplementary Lean formalization:* [`OptionalLean/Unit08_ModalLogic.lean`](OptionalLean/Unit08_ModalLogic.lean) (formalizing modal correspondence theorems and the constant-domain Barcan Formula).

---

### Weeks 13–14 (Unit 09): Paraconsistent Logic & Dialetheism — Belnap & Priest
- **Primary Texts:**
  - **Week 13:** Nuel Belnap, "How a Computer Should Think" (1977) *(formal companion: "A Useful Four-Valued Logic", 1977)*.
  - **Week 14:** Graham Priest, "The Logic of Paradox" (1979), §§I–IV *(optional: §§V–VI on quantifiers and metatheory)*.
- **Theoretical Commentary:**
  - Both classical and intuitionistic calculi validate the **Principle of Explosion** (*ex falso quodlibet*: $P, \neg P \vdash Q$), whereby a single local inconsistency trivializes the consequence relation by entailing every formula of the language.
  - **Belnap** examines automated reasoning over large-scale information systems receiving uncoordinated reports from fallible sources. He formulates First-Degree Entailment ($\mathbf{FDE}$) over four epistemic values organized in truth and information bilattices: `None` (neither asserted nor denied), `T` (asserted only), `F` (denied only), and `Both` (overdetermined/contradictory input).
  - **Priest** advances a stronger metaphysical thesis (*dialetheism*): in the three-valued **Logic of Paradox** ($\mathbf{LP}$), semantic paradoxes such as the Liar are analyzed as genuine *dialetheias*—propositions simultaneously true and false (taking designated value $\mathbf{B}$). Both $\mathbf{FDE}$ and $\mathbf{LP}$ invalidate Explosion, and consequently invalidate Disjunctive Syllogism ($P \lor Q, \neg P \vdash Q$) and Modus Ponens for the material conditional ($\neg P \lor Q$).
- **Analytical Discussion Questions:**
  1. Belnap interprets `Both` *epistemically* (conflicting reports within an information state), whereas Priest interprets $\mathbf{B}$ *alethically/ontologically* (true contradictions). To what extent does formal paraconsistency remain neutral with respect to dialetheist metaphysics?
  2. As C.I. Lewis demonstrated, Explosion follows directly from Disjunction Introduction and Disjunctive Syllogism. What are the proof-theoretic consequences for ordinary mathematical and scientific reasoning if Disjunctive Syllogism ($P \lor Q, \neg P \vdash Q$) fails in the presence of inconsistent premises?
  3. Does Priest's $\mathbf{LP}$ provide a stable resolution of semantic antinomies, or do strengthened "revenge" constructions ("This sentence is *exclusively* false") reinstate the paradox at the metalinguistic level?
- **Formal Derivation & Computational Practicum ([`labs/09_belnap_paraconsistent_db.py`](labs/09_belnap_paraconsistent_db.py)):**
  - Execute `python3 labs/09_belnap_paraconsistent_db.py` to model Belnap's four-valued epistemic database (`None`, `T`, `F`, `Both`), contrasting classical deductive trivialization under conflicting sensor assertions against localized inconsistency containment in $\mathbf{FDE}$ and verifying the countermodel to Disjunctive Syllogism.
  - **Week 14 formal matrix verification:** In Priest's $\mathbf{LP}$, assign $v(P) = \mathbf{B}$ (both true and false) and $v(Q) = \mathbf{F}$ (exclusively false), and verify whether Disjunctive Syllogism ($P \lor Q, \neg P \vdash Q$) preserves designated truth-values ($\{\mathbf{T}, \mathbf{B}\}$).
  - *Supplementary Lean formalization:* [`OptionalLean/Unit09_BelnapPriest.lean`](OptionalLean/Unit09_BelnapPriest.lean) (formalizing Belnap $\mathbf{FDE}$ and Priest $\mathbf{LP}$, contrasting the failure of Excluded Middle in $\mathbf{FDE}$ with its validity in $\mathbf{LP}$).

---

### Week 15 (Unit 10): Capstone — Propositions as Types & the Curry–Howard Correspondence
- **Primary Text:** Philip Wadler, "Propositions as Types" (2015). *(Supplementary monograph: Per Martin-Löf, "On the Meanings of the Logical Constants and the Justifications of the Logical Laws", 1983 Siena Lectures.)*
- **Reference Text:** *Theorem Proving in Lean 4*, Ch. 2 & 3 (dependent type theory and proof terms).
- **Theoretical Commentary:**
  - Wadler traces the historical convergence of two independently developed foundational paradigms—**Gentzen's** natural deduction (1934) and **Church's** typed $\lambda$-calculus (1932/1940)—which Curry (1934), Howard (1969), and Martin-Löf (1971–1984) established to be **isomorphic** (the **Curry–Howard correspondence**):
    - Implication $A \to B$ $\iff$ Function type `A → B`
    - Conjunction $A \land B$ $\iff$ Cartesian product type `A × B`
    - Disjunction $A \lor B$ $\iff$ Disjoint sum (coproduct) type `A ⊕ B`
    - Universal quantification $\forall x : \alpha, B(x)$ $\iff$ Dependent $\Pi$-type `(x : α) → B x`
    - Existential quantification $\exists x : \alpha, B(x)$ $\iff$ Dependent $\Sigma$-type `(x : α) × B x`
    - Falsity $\bot$ $\iff$ Uninhabited empty type `Empty`
    - Proof normalization (Gentzen cut/detour elimination) $\iff$ Program evaluation ($\beta$-reduction)
- **Analytical Discussion Questions:**
  1. Wadler argues that the exact structural isomorphism between natural deduction and typed $\lambda$-calculus indicates that the Curry–Howard correspondence is an objective mathematical *discovery* rather than an arbitrary engineering *convention*. How strong is his philosophical case against formalism and conventionalism?
  2. Under the propositions-as-types interpretation, constructive proofs correspond directly to terminating functional programs, whereas classical axioms (`Classical.em`, Peirce's Law) correspond in programming languages to control operators such as `call/cc` (first-class continuations). What light does this computational interpretation shed on the classical–constructivist debate?
  3. Retrospectively across the fifteen units, how does machine-checked formalization transform philosophical analysis—both in exposing tacit assumptions and in delineating aspects of meaning that resist formal encoding?
- **Formal Derivation & Core Lean 4 Practicum III ([`LogicTutorial/Lab03_CurryHowardProofsAsPrograms.lean`](LogicTutorial/Lab03_CurryHowardProofsAsPrograms.lean)):**
  - **Core Lean Lab 03:** Formulate parallel derivations as **high-level tactic scripts** (`intro`, `apply`, `constructor`, `cases`) and **explicit typed $\lambda$-calculus terms** (`fun x => ...`, `Prod`, `Sum`, `Empty.elim`)—revisiting currying from the Week 6 Gentzen natural-deduction practicum simultaneously as a tactic derivation, a propositional proof term, and an executable functional program.
