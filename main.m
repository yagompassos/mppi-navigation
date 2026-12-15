clear; clc; close all;
%% Modele du robot
%etat
X = zeros(4,1); % x, y, theta, vit de braquage
u = zeros(2,1); % vitesse, vit de braquage
D = 0.5;
vit_braquage_max = 0.6 % rad/s

%% Cibles et Obstacles
Pos_depart = [0, 0];
Pos_arrive = [10,10];
% [x_centre, y_centre, rayon]
obstacles = [
    2, 3, 0.8;
    4, 6.2, 1.4;
    8, 2, 0.8;
    6, 4, 0.7
];
% distance de securité au cercle
marge = 0.5; 



%% 
plotagem(obstacles, marge)