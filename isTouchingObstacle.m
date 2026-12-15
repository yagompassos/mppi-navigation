function r = isTouchingObstacle(P, obstacles, marge)
    r = false;
    for i=1:length(obstacles)
        if distToPoint(P, obstacles(i, 1:2)) <= obstacles(i,3) + marge;
            r = true;
            return;
        end
    end
end
