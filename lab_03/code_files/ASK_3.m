u = @(t) t >= 0;
t5 = -1:0.01:5;
h5 = u(t5) - 0.5*u(t5-1) - 0.5*u(t5-3);

figure(2);
plot(t5, h5, 'LineWidth', 2);
title('Άσκηση 5: h(t) = u(t) - 0.5u(t-1) - 0.5u(t-3)');
xlabel('t'); ylabel('h(t)');
ylim([-0.2 1.2]);
grid on;