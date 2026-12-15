# Early attempts

These are the versions that came before the one in `src`. They are kept to show how the project developed. Open this folder in MATLAB to run them.

1. **Scripted motion** (`MonoTentacle`, `Dynamic`, `TentacleAcceleration`). The tentacle follows a fixed sequence of movements. This was the first test of the simulation.
2. **Rule-based controller** (`SmartPlay`, `SmartDynamic`, `SmartTentacle`). The tentacle reacts to where the prey is. `SmartPlay` runs it from 400 starting positions and records 28,476 samples, which are stored in `SmartSample.mat`.
3. **Network that controls every joint** (`Training`, `ResetNetwork`, `NeuralDynamic`, `NeuralTentacle`, `PlayMovie`). A 42-38-38-19 network tries to predict the 19 angular accelerations directly from those samples.

The third attempt did not work: the saved network predicts the accelerations worse than always guessing their average. That is why the final version only asks the network to choose between four movements.

## Known problems

- In `NeuralTentacle.m`, the line for `rhodot` has a misplaced bracket: `sqrt(rf0(1)^2+rf0(2))^2` should be `sqrt(rf0(1)^2+rf0(2)^2)`.
- `Training.m` overwrites `NeuralNetworkVaribles.mat` each time it runs.
- `SmartPlay.m` draws every recorded frame, so it is slow.
