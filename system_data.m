%Store electrical parameters

%System base values
baseMVA=100;
baseKV=115;
%Bus load data - [Bus 1; Bus 2; Bus 3]
P_load = [0;40;30];
Q_load = [0;20;15];

%Transmission line impedances
Z12 = 0.02 +1i*0.06;
Z23 = 0.025 +1i*0.075;
Z13 = 0.01 +1i*0.04;
%Generator Voltage
V1=1.0;

%Line admittance - Y = 1/Z
Y12 =1/Z12;
Y23 = 1/Z23;
Y13 = 1/Z13;
%Y-bus matrix
Ybus=[Y12+Y13, -Y12, -Y13; -Y12, Y12+Y23, -Y23; -Y13, -Y23, Y13+Y23];

disp('Bus Admittance Matriz:');
disp(Ybus);
