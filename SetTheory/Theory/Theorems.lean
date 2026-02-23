import SetTheory.Theory.Axioms

theorem x_em_ex : ∀ (x : Set), x ∈ x → False :=
  fun(x : Set) =>
    fun(h : x ∈ x) =>
      let ⟨x_x, x_x_h⟩ := pairing x x
      let ⟨y, hy⟩ := (foundation x_x) ⟨x, x_x_h.left⟩
      let y_eq_x := ((x_x_h.right).right y) hy.left
      let sub_proof : y = x → False :=
        fun(h1 : y = x) =>
          let hy_x := h1 ▸ hy
          hy_x.right ⟨x, And.intro h x_x_h.left⟩
      Or.elim y_eq_x
        sub_proof
        sub_proof

theorem union_exists : ∀ (x y : Set), ∃ z, z = union x y :=
  fun(x y : Set) =>
  let ⟨x_y_pair, hpair_x, hpair_y, hpair_only⟩ := pairing x y
    let ⟨pair_u, hpu⟩ := union_axiom x_y_pair
    let mem_pair_u : ∀ u, u ∈ pair_u ↔ u ∈ x ∨ u ∈ y :=
      fun u => Iff.intro
        (fun hu =>
          let ⟨w, hw_in_pair, hu_in_w⟩ := (hpu u).mp hu
          (hpair_only w hw_in_pair).elim
            (fun hw_eq_x => Or.inl (hw_eq_x ▸ hu_in_w))
            (fun hw_eq_y => Or.inr (hw_eq_y ▸ hu_in_w)))
        (fun hor =>
          (hpu u).mpr (hor.elim
            (fun hux => ⟨x, hpair_x, hux⟩)
            (fun huy => ⟨y, hpair_y, huy⟩)))
    ⟨pair_u, (binary_union x y pair_u).mpr mem_pair_u⟩
