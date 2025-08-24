clear
clc
close all

%% define constants
x0 = [85;
       0;
       0;
       0;
       0;
       0;
       0;
       0.1;
       0];
   
u = [0;
    -0.1;
    0;
    0;
    0.08];


%% control limits
u1min = -25*pi/180;
u1max = 25*pi/180;

u2min = -25*pi/180;
u2max = 10*pi/180;

u3min = -30*pi/180;
u3max = 30*pi/180;

%u4min = 0.5*pi/180;
u4min=0;
u4max = 10*pi/180;

u5min = 0.5*pi/180;
u5max = 10*pi/180;


%% time
TF = 3*60;






%% run the model
sim('RCAMsimulation.slx')

%% Plot the data
t=simX.Time;

u1=simU.data(:,1);
u2=simU.data(:,2);
u3=simU.data(:,3);
u4=simU.data(:,4);
u5=simU.data(:,5);

x1=simX.data(:,1);
x2=simX.data(:,2);
x3=simX.data(:,3);
x4=simX.data(:,4);
x5=simX.data(:,5);
x6=simX.data(:,6);
x7=simX.data(:,7);
x8=simX.data(:,8);
x9=simX.data(:,9);

figure
subplot(5,1,1)
plot(t,u1)
legend('u_1')
grid on

subplot(5,1,2)
plot(t,u2)
legend('u_2')
grid on

subplot(5,1,3)
plot(t,u3)
legend('u_3')
grid on

subplot(5,1,4)
plot(t,u4)
legend('u_4')
grid on

subplot(5,1,5)
plot(t,u5)
legend('u_5')
grid on

%plot the states
figure

%u,v,w
subplot(3,3,1)
plot(t,x1)
legend('u')
grid on

subplot(3,3,4)
plot(t,x2)
legend('v')
grid on

subplot(3,3,7)
plot(t,x3)
legend('w')
grid on

%p,q,r
subplot(3,3,2)
plot(t,x4)
legend('p')
grid on

subplot(3,3,5)
plot(t,x5)
legend('q')
grid on

subplot(3,3,8)
plot(t,x6)
legend('r')
grid on

%phi, theta, psi
subplot(3,3,3)
plot(t,x7)
legend('phi')
grid on

subplot(3,3,6)
plot(t,x8)
legend('theta')
grid on

subplot(3,3,9)
plot(t,x9)
legend('psi')
grid on
