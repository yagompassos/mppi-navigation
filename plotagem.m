function plotagem(obstacles, marge)
    figure('Color','w');
    axis([0 10 0 10]);
    hold on; grid on; axis equal;
    xlabel('X'); ylabel('Y');
        
    theta = linspace(0, 2*pi, 200); 
    
    for i = 1:size(obstacles,1)
        xc = obstacles(i,1);
        yc = obstacles(i,2);
        r  = obstacles(i,3);
        
        % cercle du obstacle
        x_obs = xc + r*cos(theta);
        y_obs = yc + r*sin(theta);
        fill(x_obs, y_obs, [0.85 0.2 0.2], ...
             'FaceAlpha', 0.5, ...
             'EdgeColor', 'k', ...
             'LineWidth', 1.5);
        
        % Contour de la marge de securité
        r_safe = r + marge;
        x_safe = xc + r_safe*cos(theta);
        y_safe = yc + r_safe*sin(theta);
        plot(x_safe, y_safe, '--', ...
             'Color', [0 0.4 0.8], ...
             'LineWidth', 2);
    end
  
    hold off;
end