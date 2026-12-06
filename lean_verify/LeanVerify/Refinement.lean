import LeanVerify.Correctness
namespace LeanVerify
def palestine_sovereign_aiInitNode : NodeGuardState := { paused := false, spent := 0, usedNonces := [] }
example : (palestine_sovereign_aiExecute palestine_sovereign_aiInitNode 101 5 true).isSome = true := by decide
example : palestine_sovereign_aiExecute palestine_sovereign_aiInitNode 101 5 false = none := by decide
example : palestine_sovereign_aiExecute { palestine_sovereign_aiInitNode with usedNonces := [101] } 101 5 true = none := by decide
end LeanVerify
