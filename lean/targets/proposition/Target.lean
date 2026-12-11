import Mathlib

def wishpool_target_prop : Prop :=
  let moves : List Nat → List (List Nat) := fun partition =>
    let rowMoves := (List.range partition.length).map fun row =>
      partition.take row ++ partition.drop (row + 1)
    let columnMoves := (List.range (partition.headD 0)).map fun column =>
      (partition.map fun width => if column < width then width - 1 else width).filter
        (fun width => width != 0)
    rowMoves ++ columnMoves
  -- Each legal move removes at least one cell, so the cell count bounds play length.
  let grundy : Nat → List Nat → Nat :=
    Nat.rec (motive := fun _ => List Nat → Nat) (fun _ => 0)
      (fun _ evaluateSmaller partition =>
        let values := (moves partition).map evaluateSmaller
        -- A list of this length misses a number between zero and its length.
        ((List.range (values.length + 1)).find? (fun value => !(values.contains value))).getD 0)
  ∀ n : Nat, 1 ≤ n →
    let staircase := (List.range n).map (fun row => n - row)
    grundy staircase.sum staircase =
      if n % 2 = 0 then 0 else if n = 1 ∨ n = 3 ∨ n = 5 then 1 else 2
