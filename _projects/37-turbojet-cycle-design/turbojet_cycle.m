clear; clc; close all;
gamma = 1.4;
cp = 1004;
R = 287.05;
Tt4 = 1170;
h_PR = 43e6;
PR = linspace(5, 40, 200);
T0 = [288.15, 288.15, 249.15, 231.6];
P0 = [101325, 101325, 47217, 32179];
M0 = [0.286, 0.708, 0.683, 0.89];
SegmentNames = {'Takeoff (SL, M=0.286)', 'Climb 1 (SL, V=241m/s)', ...
    'Climb 2 (6km, V=216m/s)', 'Cruise (8.7km, M=0.89)'};
ST = zeros(length(SegmentNames), length(PR));
TSFC = zeros(length(SegmentNames), length(PR));
for i = 1:length(SegmentNames)

    a0 = sqrt(gamma * R * T0(i));
    V0 = M0(i) * a0;

    tau_r = 1 + ((gamma - 1) / 2) * M0(i)^2;
    tau_lambda = Tt4 / T0(i);

    for j = 1:length(PR)
        pi_c = PR(j);
        tau_c = pi_c ^ ((gamma - 1) / gamma);

        tau_t = 1 - (tau_r / tau_lambda) * (tau_c - 1);

        core_pressure_check = tau_r * tau_c * tau_t;

        if core_pressure_check > 1
            V9 = a0 * sqrt((2 / (gamma - 1)) * (tau_lambda / (tau_r * tau_c)) ...
                * (core_pressure_check - 1));

            ST(i,j) = V9 - V0;

            f = (cp * T0(i) / h_PR) * (tau_lambda - tau_r * tau_c);

            TSFC(i,j) = (f / ST(i,j)) * 1e6;
        else
            ST(i,j) = NaN;
            TSFC(i,j) = NaN;
        end
    end
end
colors = {'#0072BD', '#D95319', '#EDB120', '#7E2F8E'};
linewidth = 2;
figure('Name', 'Specific Thrust vs. PR', 'Position', [100, 100, 700, 500]);
hold on; grid on;
for i = 1:4
    plot(PR, ST(i,:), 'LineWidth', linewidth, 'Color', colors{i});
end
title('Specific Thrust vs. Compressor Pressure Ratio (\pi_c)');
xlabel('Compressor Pressure Ratio, \pi_c');
ylabel('Specific Thrust (N \cdot s / kg)');
legend(SegmentNames, 'Location', 'northeast');
set(gca, 'FontSize', 12);
figure('Name', 'TSFC vs. PR', 'Position', [150, 150, 700, 500]);
hold on; grid on;
for i = 1:4
    plot(PR, TSFC(i,:), 'LineWidth', linewidth, 'Color', colors{i});
end
title('Thrust Specific Fuel Consumption vs. Pressure Ratio (\pi_c)');
xlabel('Compressor Pressure Ratio, \pi_c');
ylabel('TSFC (mg / N \cdot s)');
legend(SegmentNames, 'Location', 'northwest');
set(gca, 'FontSize', 12);
figure('Name', 'TSFC vs. Specific Thrust', 'Position', [200, 200, 700, 500]);
hold on; grid on;
for i = 1:4
    plot(ST(i,:), TSFC(i,:), 'LineWidth', linewidth, 'Color', colors{i});
end
title('Engine Design Carpet Plot: TSFC vs. Specific Thrust');
xlabel('Specific Thrust (N \cdot s / kg)');
ylabel('TSFC (mg / N \cdot s)');
legend(SegmentNames, 'Location', 'northeast');
set(gca, 'FontSize', 12);
disp('Parametric Cycle Analysis Complete! Plots generated.');
