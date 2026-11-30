u = @(t) t >= 0;
t7 = -1:0.01:5;
y7 = (t7.^2 / 2) .* u(t7); 

figure(4);
plot(t7, y7, 'LineWidth', 2);
title('Άσκηση 7: y(t) = (t^2 / 2)u(t)');
xlabel('t'); ylabel('y(t)');
grid on;