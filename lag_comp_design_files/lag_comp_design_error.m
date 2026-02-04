G = tf([2], [1 2 0]);
D = tf([1 0.1], [1 0.01]);
sys_1 = feedback(G,1);
sys_2 = feedback(D*G, 1);
t = 0:0.1:50;
u = t;
[y_uncomp, ~] = lsim(sys_1, u, t);
[y_comp, ~] = lsim(sys_2, u, t);
Error_Uncomp = u - y_uncomp';
Error_Comp   = u - y_comp';

figure('Color', 'white');
plot(t, Error_Uncomp, 'LineWidth', 2); hold on;
plot(t, Error_Comp, 'LineWidth', 2);
grid on;
legend('Uncompensated System', 'Compensated System (Lag Design)');
title('Steady-State Error Comparison (Ramp Input)');
xlabel('Time (seconds)');
ylabel('Error Amplitude');
