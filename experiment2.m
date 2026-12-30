%Experiment 2: Increasing Electrical Demand

clc;
clear;
close all;
system_data;
%Loading scenarios
load_factors=[1 1.25 1.5 1.75 2];

%Storing original loads
P_original = P_load;
Q_original = Q_load;

n=length(load_factors); %number of scenarios
total_demand = zeros(1,n);%result arrays

V2_results = NaN(1,n);
V3_results = NaN(1,n);
loss_results = NaN(1,n);

%Running simulation for each loading scenario
for k=1:n
    %increasing electrical demand
    P_load = P_original * load_factors(k);
    Q_load = Q_original * load_factors(k);

    %total active power demand
    total_demand(k) = sum(P_load);

    %run power flow
    [V,iterations,converged] = power_flow(Ybus,P_load,Q_load,baseMVA, V1);
    
    %checking convergence
    if converged
        %voltage magnitudes
        Vm=abs(V);

        %storing bus voltages
        V2_results(k) = Vm(2);
        V3_results(k) = Vm(3);

        %transmission line losses
        [P_losses, P_total_loss, I_lines] = line_losses(V, Z12, Z23, Z13, baseMVA);

        %storing total transmission losses
        loss_results(k)=P_total_loss;

        fprintf('\nScenario %d\n',k);
        fprintf('Total Demand: %.2f MW\n', total_demand(k));
        fprintf('Bus 2 Voltage: %.6f p.u.\n', Vm(2));
        fprintf('Bus 3 Voltage: %.6f p.u.\n', Vm(3));
        fprintf('Total Losses: %.6f MW\n', P_total_loss);
        fprintf('Iterations: %d\n',iterations);
    else 
        fprintf('\nScenario %d did not converge.\n',k);
    end

end 

%Graph 1: voltage vs electrical demand
figure;
plot(total_demand, V2_results, '-o','LineWidth',2);
hold on;
plot(total_demand, V3_results, '-s','LineWidth',2);
xlabel('Total Electrical Demand (MW)');
ylabel('Voltage Magnitude (p.u.)');
title('Bus Voltage vs Electrical Demand');

legend('Bus 2','Bus 3');
grid on;
saveas(gcf,'Voltage_vs_Demand.png');

%Graph 2: transmission losses vs electrical demand
figure;
plot(total_demand,loss_results,'-o','LineWidth',2);
xlabel('Total Electrical Demand (MW)');
ylabel('Total Transmission Losses (MW)');
title('Transmission Losses vs Electrical Demand');
grid on;
saveas(gcf,'Losses_vs_Demand.png');


%experiment 2 results
Results = table(load_factors',total_demand',V2_results',V3_results',loss_results', ...
    'VariableNames',{'LoadFactor','Demand_MW','Bus2_Voltage','Bus3_Voltage','Losses_MW'});
disp('Experiment 2 Results:');
disp(Results);
writetable(Results, 'Experiment2_Results.csv');

