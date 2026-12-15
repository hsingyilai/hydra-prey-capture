# Hydra prey capture with a neural network

A 2D MATLAB simulation of a *Hydra* tentacle catching its prey. A small neural network, written from scratch, decides what the tentacle does at each moment.

<a href="docs/capture-slow.mp4"><img src="docs/images/capture.gif" width="800" alt="Left: the tentacle curls around the prey and pulls it to the mouth. Right: the activation of the four output neurons."></a>

*Left: tentacle (blue), prey (black) and mouth (red). Right: activation of the four output neurons: 1 approach, 2 grab, 3 twist, 4 pull. Recorded in MATLAB in January 2019.*

[Watch it in slow motion](docs/capture-slow.mp4) (3 min, no sound) to follow each decision of the network.

This was my solo final project for Experimental Physics at the Department of Physics, National Tsing Hua University (December 2018 to January 2019). The course was about learning MATLAB. I was also teaching myself about neural networks, so I wrote the network, backpropagation and gradient descent by hand instead of using a toolbox.

## How it works

<img src="docs/images/model.png" width="380" alt="The tentacle as a chain of points, with the angles between segments and the forces on the prey"> <img src="docs/images/network.png" width="380" alt="The network: prey position and 19 joint angles in, four actions out">

**Simulation.** The tentacle is a chain of 20 points joined by rigid segments, described by 19 angles. The prey is a single particle. It feels a Lennard-Jones force from every point of the tentacle and a drag force proportional to the square of its speed. The prey is caught when it comes within 2 units of the origin, where the mouth is.

**Actions.** I designed four movements by hand: approach, grab, twist and pull. Each one sets the angular acceleration of every joint.

**Network.** The network chooses which movement to use. Its 21 inputs are the prey's position (ρ, φ) and the 19 angles. It has two hidden layers of 12 and 8 neurons and four outputs, and the strongest output wins.

**Training.** A rule-based controller catches the prey once, and 74 moments from that run become the training samples. The network learns to make the same choices by full-batch gradient descent on the squared error. The backpropagated error is averaged over the neurons of each layer instead of summed, which works like a smaller learning rate for the earlier layers.

## Running it

You need MATLAB R2017a or later. No toolboxes are required. Open the `src` folder in MATLAB and run:

| Script | What it does |
| --- | --- |
| `SemiNeuralPlay` | Main demo: the trained network catches the prey |
| `SemiPlay` | The rule-based controller that the network learns from |
| `MakeSemiSample` | Rebuilds the 74 training samples |
| `ResetSemiNetwork`, then `SemiTraining` | Trains a new network from random weights |

Training saves to `SemiNetworkRetrained.mat` and leaves the original `SemiNetwork.mat` alone. To watch your own network, change `networkFile` in `SemiNeuralPlay.m`.

Training goes through the samples 10,000 times by default, so it can take a while. Results depend on the random starting weights. In a Python check with 12 random starts, 11 of the trained networks caught the prey. If yours misses, run `SemiTraining` again to continue, or reset and start over.

## Results and limits

- The trained network catches the prey from the starting position it was trained on, (0, 15). It makes the same choice as the rule-based controller on 71 of the 74 training samples.
- It only partly works from other positions. On a grid of 72 starting points it caught the prey from 26 of the 36 above the mouth and none of the 36 below. The rule-based controller caught 35 of 36 in each half. All the training samples come from one run with the prey above the mouth.
- The network only chooses between movements. The movements themselves are designed by hand.
- The tentacle pushes the prey, but the prey does not push back.

The numbers in this section come from a later re-implementation of the simulation in Python, which reproduces the saved MATLAB samples to rounding error.

## Files

- `src/`: the final version
- `early-attempts/`: earlier versions, including a larger network that did not work ([details](early-attempts/README.md))
- `docs/report.docx`: the original course report

The code is from 2018 and 2019. In 2026 it was tidied up for publication: unused lines were removed, the network file became a setting, and `MakeSemiSample.m` and `ResetSemiNetwork.m` were added so that the training can be repeated.

## References

- J. Szymanski and R. Yuste, "Cellular multifunctionality in the muscle activity of *Hydra vulgaris*," bioRxiv (2018). [doi:10.1101/489930](https://doi.org/10.1101/489930)
- A. V. Klimovich and T. C. G. Bosch, "Rethinking the Role of the Nervous System: Lessons From the *Hydra* Holobiont," BioEssays 40, 1800060 (2018). [doi:10.1002/bies.201800060](https://doi.org/10.1002/bies.201800060)
- C. Dupre and R. Yuste, "Non-overlapping Neural Networks in *Hydra vulgaris*," Current Biology 27, 1085–1097 (2017). [doi:10.1016/j.cub.2017.02.049](https://doi.org/10.1016/j.cub.2017.02.049)
- A. P. Murillo-Rincon et al., "Spontaneous body contractions are modulated by the microbiome of *Hydra*," Scientific Reports 7, 15937 (2017). [doi:10.1038/s41598-017-16191-x](https://doi.org/10.1038/s41598-017-16191-x)
- Videos I learned neural networks from: [1](https://www.youtube.com/watch?v=aircAruvnKk), [2](https://www.youtube.com/watch?v=IHZwWFHWa-w), [3](https://www.youtube.com/watch?v=Ilg3gGewQ5U), [4](https://www.youtube.com/watch?v=tIeHLnjs5U8)

## License

The code is under the [MIT License](LICENSE).
