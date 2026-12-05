import LeanVerify.Correctness
namespace LeanVerify
def john_dalton_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (john_dalton_aiDisburse john_dalton_aiInitReserve 7 200).isSome = true := by decide
example : john_dalton_aiDisburse john_dalton_aiInitReserve 9 200 = none := by decide
example : john_dalton_aiDisburse john_dalton_aiInitReserve 7 600 = none := by decide
end LeanVerify
