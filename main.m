clear; clc; close all;
%% Modele du robot
% etat
X = zeros(4,1); % x, y, theta, vit de braquage
u = zeros(2,1); % vitesse, vit de braquage
D_empattement = 0.5;
vit_braquage_max = 0.6; % rad/s

%% Cibles et Obstacles
Pos_depart = [0, 0];
Pos_cible = [10,10];
% [x_centre, y_centre, rayon]
obstacles = [
    2, 2.5, 1.0;
    4, 7, 0.9;
    6, 4, 1.0;
    10, 7, 0.8;
];
% distance de securité au cercle
marge = 0.5; 

%% Paramètres MPPI
N=25;
K=500;
Cout_collision = 1e5;
lamda = 5;
weight_attraction = 2; % wd
weight_vitesse = 1; % wv
v_ref = 2;
kv = 1;
dt = 0.1;


%% mmpi
u_horizon = zeros(2, N);
Pos_actuelle = Pos_depart;

traj = mppi(X, u_horizon, Pos_actuelle, Pos_cible, obstacles, marge, N, K, Cout_collision, ...
    lamda, weight_attraction, weight_vitesse, v_ref, kv, dt, D_empattement, vit_braquage_max);

%% 
plotagem(obstacles, marge, traj, Pos_depart, Pos_cible);