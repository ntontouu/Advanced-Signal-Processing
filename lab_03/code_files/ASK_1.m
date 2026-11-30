u = @(t) t >= 0;
t1 = -5:0.01:5;
y1a = 2 * u(1 - t1);
y1b = u(t1 + 4) - u(t1 - 4);

figure(1);
subplot(2,1,1); 
plot(t1, y1a, 'LineWidth', 2); 
title('1a: 2u(1-t)'); grid on; ylim([-0.5 2.5]);

subplot(2,1,2); 
plot(t1, y1b, 'LineWidth', 2); 
title('1b: u(t+4) - u(t-4)'); grid on; ylim([-0.5 1.5]);