/-
QCC Task 2 finite core: PR-box behaviour, no-signalling, CHSH value,
and the smallest random-access-code instance of information causality.
Probabilities are encoded scaled by 2 as integers (prBox2 a b x y = 2P),
since core Lean rational arithmetic does not reduce under decide.
Lean 4.28.0, core only, no imports.
Human-Curated, AI-Enabled (HCAE).
-/

namespace QccTask2

/-- Twice the PR-box probability: 2P(a,b|x,y) = 1 if a XOR b = x AND y, else 0. -/
def prBox2 (a b x y : Bool) : Int :=
  if (a ^^ b) = (x && y) then 1 else 0

/-- Normalization in every context: sum of 2P over outcomes is 2. -/
theorem prBox2_normalized (x y : Bool) :
    prBox2 false false x y + prBox2 false true x y +
    prBox2 true false x y + prBox2 true true x y = 2 := by
  cases x <;> cases y <;> decide

/-- Alice marginal: sum over b of 2P is 1 (P = 1/2), independent of y. -/
theorem prBox2_marginalA (a x y : Bool) :
    prBox2 a false x y + prBox2 a true x y = 1 := by
  cases a <;> cases x <;> cases y <;> decide

/-- Bob marginal: sum over a of 2P is 1 (P = 1/2), independent of x. -/
theorem prBox2_marginalB (b x y : Bool) :
    prBox2 false b x y + prBox2 true b x y = 1 := by
  cases b <;> cases x <;> cases y <;> decide

/-- Twice the correlator, outcomes mapped false -> +1, true -> -1. -/
def correlator2 (x y : Bool) : Int :=
  prBox2 false false x y - prBox2 false true x y
    - prBox2 true false x y + prBox2 true true x y

theorem correlator2_values :
    correlator2 false false = 2 ∧ correlator2 false true = 2 ∧
    correlator2 true false = 2 ∧ correlator2 true true = -2 := by
  decide

/-- Twice the CHSH correlator sum is 8, so the sum attains the algebraic maximum 4. -/
theorem chsh2_eq_eight :
    correlator2 false false + correlator2 false true
      + correlator2 true false - correlator2 true true = 8 := by
  decide

/-
Random access code, smallest instance: Alice holds independent bits
a0, a1; Bob holds index k. They share one PR box. Alice inputs
x = a0 XOR a1, receives alpha, and sends the single message bit c = alpha XOR a0.
Bob inputs y = k, receives beta, and guesses g = c XOR beta.
The PR relation alpha XOR beta = x AND y makes the guess always correct.
-/
theorem rac_guess_correct (a0 a1 k alpha beta : Bool)
    (hrel : (alpha ^^ beta) = ((a0 ^^ a1) && k)) :
    ((alpha ^^ a0) ^^ beta) = (if k then a1 else a0) := by
  cases a0 <;> cases a1 <;> cases k <;> cases alpha <;> cases beta <;>
    simp_all

/-- The guess is correct for both indices, with one communicated bit. -/
theorem rac_both_indices (a0 a1 alpha beta0 beta1 : Bool)
    (h0 : (alpha ^^ beta0) = ((a0 ^^ a1) && false))
    (h1 : (alpha ^^ beta1) = ((a0 ^^ a1) && true)) :
    ((alpha ^^ a0) ^^ beta0) = a0 ∧ ((alpha ^^ a0) ^^ beta1) = a1 := by
  constructor
  · exact rac_guess_correct a0 a1 false alpha beta0 h0
  · exact rac_guess_correct a0 a1 true alpha beta1 h1

/-
Information-causality arithmetic for this instance, at the level the
finite core can carry: perfect guessing of each of two independent
uniform bits gives one bit of mutual information per index (the Shannon
entropy step is carried in prose), totalling 2, exceeding m = 1.
-/
theorem ic_arithmetic : (1 : Int) + 1 > 1 := by decide

/-- The communicated message is a single bit: two possible values. -/
theorem message_values (m : Bool) : m = false ∨ m = true := by
  cases m <;> simp

end QccTask2

#print axioms QccTask2.prBox2_normalized
#print axioms QccTask2.prBox2_marginalA
#print axioms QccTask2.prBox2_marginalB
#print axioms QccTask2.correlator2_values
#print axioms QccTask2.chsh2_eq_eight
#print axioms QccTask2.rac_guess_correct
#print axioms QccTask2.rac_both_indices
#print axioms QccTask2.ic_arithmetic
#print axioms QccTask2.message_values
