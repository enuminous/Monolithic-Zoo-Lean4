import Registry

/-!
ZOO-CR-001: abstract Church-Rosser / confluence framework.
This file defines reduction-theoretic vocabulary and conservative per-animal
triage. No animal-specific reduction relation or CR proof is implied.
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

/-- Assessment concerns the current Lean abstraction, not the whole upstream
program. functionalOnly is not a non-confluence result. -/
inductive Assessment where
  | functionalOnly
  | transitionRelationRequired
  | unresolvedScope
  | crProved
  | nonConfluentCounterexample
  deriving Repr, DecidableEq, BEq

def assessment : Animal → Assessment
  | .tortoise | .owl | .octopus | .gecko | .hive | .eagle | .crab
  | .shepherd | .pulse | .cat | .fox | .spider | .raven | .dolphin
  | .ant | .moth | .shark | .penguin | .bat | .hedgehog | .crocodile
  | .dragon | .turtle | .chameleon | .mantis | .weasel | .mole
  | .lynx | .cobra | .bonobo => .functionalOnly
  | .magpie | .wolf | .elephant | .jellyfish | .beaver | .bison
  | .salmon | .orca | .horse | .termite | .phoenix | .whale
  | .rhino | .axolotl | .butterfly => .transitionRelationRequired
  | .falcon => .unresolvedScope

theorem every_registered_animal_has_assessment :
    ∀ animal ∈ Zoo.Registry.all, assessment animal ≠ .crProved ∧
      assessment animal ≠ .nonConfluentCounterexample := by
  intro animal _
  cases animal <;> decide

theorem functional_only_count :
    (Zoo.Registry.all.filter (fun a => assessment a == .functionalOnly)).length = 30 := by
  decide

theorem transition_candidate_count :
    (Zoo.Registry.all.filter (fun a => assessment a == .transitionRelationRequired)).length = 15 := by
  decide

theorem unresolved_scope_count :
    (Zoo.Registry.all.filter (fun a => assessment a == .unresolvedScope)).length = 1 := by
  decide

end Zoo.CR.Registry
