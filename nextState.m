function X_next = nextState(X, u, dt, D, psi_max)
    V    = u(1);
    gama = u(2);

    x     = X(1);
    y     = X(2);
    theta = X(3);
    psi   = X(4);

    x_next     = x + dt * V * cos(theta);
    y_next     = y + dt * V * sin(theta);
    theta_next = theta + dt * (V / D) * tan(psi);
    psi_next   = max(-psi_max, min(psi_max, psi + dt * gama));

    X_next = [x_next; y_next; theta_next; psi_next];
end