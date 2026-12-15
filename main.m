clear; clc; close all;
%% Modele du robot
%etat
X = zeros(4,1); % x, y, theta, vit de braquage
u = zeros(2,1); % vitesse, vit de braquage
D = 0.5;
vit_braquage_max = 0.6; % rad/s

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

%% Paramètres MPPI
N=4;
K=3;
Cout_collision = 1e5;
lamda = 1;
wd = 1; % weight attraction 
wv = 1; % weight vitesse 
v_ref = 2;
kv = 1;
dt = 0.1;


%% mmpi
u_horizon = zeros(2, N); 
Pos_actuelle = Pos_depart;

traj = Pos_actuelle; % 

while distToPoint(Pos_actuelle, Pos_arrive) > 0.1
    S_rollout_cost = zeros(1,K);
    all_delta_u = zeros(2, N, K);

    for k = 1:K
        X_rollout = X;
        delta_u = randn(2,N); % random pertubations
        all_delta_u(:, :, k) = delta_u;

        for n = 1:N
            u_k = u_horizon(:, n) + delta_u(:, n); % input actuel reçoit pertubation (ou u_horizon(n) = u + delta_u(n)?)
            X_rollout = nextState(X_rollout, u_k, dt, D, vit_braquage_max);
            pos_k_n = [X_rollout(1), X_rollout(2)]; 
            
            % calcul de cout
            dk = distToPoint(pos_k_n, Pos_arrive);
            v_des = min(v_ref, kv * dk);

            cout_attraction = wd * dk^2;
            cout_vitesse = wv * (u(1) - v_des)^2 ;
            cout_obstacles = Cout_collision * double(isTouchingObstacle(pos_k_n, obstacles, marge));

            S_rollout_cost(k) = S_rollout_cost(k) + cout_attraction + cout_vitesse + cout_obstacles;
        end
    end 

    rho = min(S_rollout_cost);
    exp_terms = exp(-(S_rollout_cost - rho)/lamda);
    weight = exp_terms / sum(exp_terms);

    for n=1:N
            du_weighted = zeros(2, 1);
        for k = 1:K
            du_weighted = du_weighted + weight(k) * all_delta_u(:, n, k);
        end
        u_horizon(:, n) = u_horizon(:, n) + du_weighted;    end
    
    % Envoie de commande
    X = nextState(X, u_horizon(:, 1), dt, D, vit_braquage_max);
    Pos_actuelle = [X(1), X(2)];
    traj = [traj; Pos_actuelle]; %#ok<AGROW>
    u_horizon = [u_horizon(:, 2:end), zeros(2, 1)];
end


%% 
plotagem(obstacles, marge, traj, Pos_depart, Pos_arrive);