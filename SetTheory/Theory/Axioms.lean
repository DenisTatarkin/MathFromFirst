axiom Set : Type

axiom mem : Set → Set → Prop
axiom union : Set → Set → Set

infix:50 " ∈ " => mem
infix:65 " ∪ " => union

axiom extensionality :
  ∀ (a b : Set), (∀ x, x ∈ a ↔ x ∈ b) → a = b

axiom foundation :
  ∀ (x : Set), (∃ y, y ∈ x) → (∃ y, y ∈ x ∧ ¬∃ z, z ∈ y ∧ z ∈ x)

axiom pairing :
  ∀ (x y : Set), ∃ z, x ∈ z ∧ y ∈ z ∧ ∀ (u : Set), u ∈ z → u = x ∨ u = y

axiom union_axiom :
  ∀ (x : Set), ∃ y, ∀ (z : Set), z ∈ y ↔ ∃ u, u ∈ x ∧ z ∈ u

axiom binary_union (x y z : Set) : z = x ∪ y ↔ ∀ (u : Set), u ∈ z ↔ u ∈ x ∨ u ∈ y
