% This function was developped by Yago Milagres Passos
% based on this tutorial : https://www.youtube.com/watch?v=19QLyMuQ_BE
% and Professor Fraisse's slides (see repo git)

function traj = mppi(X, u_horizon, Pos_actuelle, Pos_cible, obstacles, marge, ...
                     N, K, Cout_collision, lamda, weight_attraction, weight_vitesse, v_ref, kv, dt, D_empattement, vit_braquage_max)
    traj = Pos_actuelle;
    wd = weight_attraction;
    wv = weight_vitesse;
    D = D_empattement;
    phi_max = vit_braquage_max;

    while distToPoint(Pos_actuelle, Pos_cible) > 0.1
        S_rollout_cost = zeros(1, K);
        all_delta_u = zeros(2, N, K);

        for k = 1:K
            X_rollout = X;
            delta_u = randn(2, N);
            all_delta_u(:, :, k) = delta_u;

            for n = 1:N
                u_k = u_horizon(:, n) + delta_u(:, n);
                X_rollout = nextState(X_rollout, u_k, dt, D, phi_max);
                pos_k_n = [X_rollout(1), X_rollout(2)];

                dk = distToPoint(pos_k_n, Pos_cible);
                v_des = min(v_ref, kv * dk);

                cout_attraction = wd * dk^2;
                cout_vitesse = wv * (u_k(1) - v_des)^2;
                cout_obstacles = Cout_collision * double(isTouchingObstacle(pos_k_n, obstacles, marge));

                S_rollout_cost(k) = S_rollout_cost(k) + cout_attraction + cout_vitesse + cout_obstacles;
            end
        end

        rho = min(S_rollout_cost);
        exp_terms = exp(-(S_rollout_cost - rho) / lamda);
        weight = exp_terms / sum(exp_terms);

        for n = 1:N
            du_weighted = zeros(2, 1);
            for k = 1:K
                du_weighted = du_weighted + weight(k) * all_delta_u(:, n, k);
            end
            u_horizon(:, n) = u_horizon(:, n) + du_weighted;
        end

        X = nextState(X, u_horizon(:, 1), dt, D, phi_max);
        Pos_actuelle = [X(1), X(2)];
        traj = [traj; Pos_actuelle];
        u_horizon = [u_horizon(:, 2:end), zeros(2, 1)];
    end
end