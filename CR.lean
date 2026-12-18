import Registry

/-!
# ZOO-CR-001: abstract Church–Rosser / confluence framework

This file formalizes the reduction-theoretic vocabulary only. It does not
silently assign a reduction relation to an animal: each concrete relation
must be specified from that animal's operational semantics before a CR
instance can be proved.
-/

namespace Zoo.CR

abbrev Step (State : Type) := State → State → Prop

inductive MultiStep {State : Type} (step : Step State) : State → State → Prop where
  | refl (a : State) : MultiStep step a a
  | tail {a b c : State} : step a b → MultiStep step b c → MultiStep step a c

theorem multiStep_trans {State : Type} (step : Step State)
    {a b c : State} (hab : MultiStep step a b) (hbc : MultiStep step b c) :
    MultiStep step a c := by
  induction hab with
  | refl _ => exact hbc
  | tail h ih => exact MultiStep.tail h ih

def Joinable {State : Type} (step : Step State) (a b : State) : Prop :=
  ∃ z, MultiStep step a z ∧ MultiStep step b z

def Confluent {State : Type} (step : Step State) : Prop :=
  ∀ ⦃a b c⦄, MultiStep step a b → MultiStep step a c → Joinable step b c

def ChurchRosser {State : Type} (step : Step State) : Prop :=
  ∀ ⦃a b c⦄, MultiStep step a b → MultiStep step a c → Joinable step b c

theorem churchRosser_iff_confluent {State : Type} (step : Step State) :
    ChurchRosser step ↔ Confluent step := Iff.rfl

def LocallyConfluent {State : Type} (step : Step State) : Prop :=
  ∀ ⦃a b c⦄, step a b → step a c → Joinable step b c

def NormalForm {State : Type} (step : Step State) (a : State) : Prop :=
  ¬ ∃ b, step a b

def Terminates {State : Type} (step : Step State) : Prop :=
  WellFounded (fun b a => step a b)

theorem zeroStep {State : Type} (step : Step State) (a : State) :
    MultiStep step a a := MultiStep.refl a

end Zoo.CR

namespace Zoo.CR.Registry

open Zoo.Registry

inductive Assessment where
  | notAssessed
  | notApplicable
  | proved
  deriving Repr, DecidableEq, BEq

def assessment (_animal : Animal) : Assessment := .notAssessed

theorem all_currently_not_assessed :
    ∀ animal ∈ Zoo.Registry.all, assessment animal = .notAssessed := by
  intro animal _
  rfl

end Zoo.CR.Registry
