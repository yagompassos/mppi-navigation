# MPPI Vehicle Navigation (MATLAB)
![Trajectory](assets/trajectory.png)

MATLAB implementation of Model Predictive Path Integral (MPPI) control for planar vehicle navigation with circular obstacles.

## Structure

- `main.m` - simulation setup, parameters, and execution loop
- `mppi.m` - MPPI rollout and control update logic
- `nextState.m` - discrete kinematic bicycle model with steering saturation
- `isTouchingObstacle.m` - collision check with safety margin
- `distToPoint.m` - Euclidean distance helper
- `plotagem.m` - trajectory and obstacle plotting
- `assets/` - figures (`trajectory.png`, `demo.png`)

## Usage

Open the project folder in MATLAB and run `main.m`.

## Prévision de rollouts à chaque iteration

![Rollouts](assets/demo.png)

## References

- Developed by Yago Milagres Passos
- Tutorial: https://www.youtube.com/watch?v=19QLyMuQ_BE
- Course slides: MEA5 Robotics option (Polytech / Université de Montpellier, Prof. Fraisse), included in the repository