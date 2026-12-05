import LeanVerify.Correctness
namespace LeanVerify
def jocelyn_bell_burnell_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (jocelyn_bell_burnell_aiDisburse jocelyn_bell_burnell_aiInitReserve 7 200).isSome = true := by decide
example : jocelyn_bell_burnell_aiDisburse jocelyn_bell_burnell_aiInitReserve 9 200 = none := by decide
example : jocelyn_bell_burnell_aiDisburse jocelyn_bell_burnell_aiInitReserve 7 600 = none := by decide
end LeanVerify
