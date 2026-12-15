function plotagem(obstacles, marge, traj, Pos_depart, Pos_arrive)
    figure('Color','w');
    axis([0 11 0 11]);
    hold on; grid on; axis equal;
    xlabel('X'); ylabel('Y');

    theta = linspace(0, 2*pi, 200);

    for i = 1:size(obstacles,1)
        xc = obstacles(i,1);
        yc = obstacles(i,2);
        r  = obstacles(i,3);

        x_obs = xc + r*cos(theta);
        y_obs = yc + r*sin(theta);
        fill(x_obs, y_obs, [0.85 0.2 0.2], ...
             'FaceAlpha', 0.5, ...
             'EdgeColor', 'k', ...
             'LineWidth', 1.5);

        r_safe = r + marge;
        x_safe = xc + r_safe*cos(theta);
        y_safe = yc + r_safe*sin(theta);
        plot(x_safe, y_safe, '--', ...
             'Color', [0 0.4 0.8], ...
             'LineWidth', 2);
    end

    if nargin >= 3 && ~isempty(traj)
        plot(traj(:,1), traj(:,2), '-', ...
             'Color', [0.1 0.6 0.2], ...
             'LineWidth', 2);
    end

    if nargin >= 4 && ~isempty(Pos_depart)
        plot(Pos_depart(1), Pos_depart(2), 'go', 'MarkerSize', 8, 'MarkerFaceColor', 'g');
    end

    if nargin >= 5 && ~isempty(Pos_arrive)
        plot(Pos_arrive(1), Pos_arrive(2), 'kp', 'MarkerSize', 10, 'MarkerFaceColor', 'y');
    end

    hold off;
end