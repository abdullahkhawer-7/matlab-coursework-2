% Muhammad Abdullah Khawer
% egymk9@nottingham.ac.uk

%% PRELIMINARY TASK - ARDUINO AND GIT INSTALLATION [5 MARKS]
   
clear

% Assigns arduino to the variable 'a' and recognises the port and board
a = arduino('/dev/cu.usbmodem11201' , "Uno"); 

% Writes a high 5V signal to digital pin D9 to turn LED ON
writeDigitalPin(a,'D9',1);


% Writes a low 5V signal to digital pin D9 to turn LED OFF
writeDigitalPin(a,'D9',0);


% Creates a for loop to make the LED blink 10 times 
for i = 1:10

% Writes a high 5V signal to digital pin D9 to turn LED ON
    writeDigitalPin(a,'D9',1);
    
    % Pauses the program for 0.5 seconds
    pause(0.5);
    writeDigitalPin(a,'D9',0);
    pause(0.5);
end


%% TASK 1 - READ TEMPERATURE DATA, PLOT, AND WRITE TO A LOG FILE [20 MARKS]
clear 
clc

% Assigns arduino to variable 'a'
a = arduino("/dev/cu.usbmodem11201",'Uno');


% Initialise variables and preallocate arrays

duration = 600; % Assigning variables (10 mins = 600 seconds)

time = zeros(1,duration); % Preallocate array for time data
temp_data = zeros(1,duration); % Preallocate array for temp data

v0 = 500; % Output voltage at 0C
Tc = 10; % Temperature coefficient as stated in sensor documentation

for t = 1:duration; % for loop to repeat for 10 mins

    voltage = readVoltage(a,'A0'); % Read analogue input from pin A0 on arduino
    volt_mV = voltage * 1000; % Convert volts to millivolts

   
    
    % Converting raw voltage to temperature using functions from sensor
    % documentation
    temp_data(t) = (volt_mV - v0) / Tc;


    % Ensures time is counted in minutes 
    time(t) = (t-1)/60;

    pause(1);

end

% Calculates minimum, maximum and average temperature
min_temp = min(temp_data);
max_temp = max(temp_data);
avg_temp = mean(temp_data);


% Plots a graph of temperature against time
figure;
plot(time, temp_data);

% Labels for axis and adding graph title
xlabel('Time (Mins)');
ylabel('Temperature (°C)');
title('Graph of Temperature vs Time');


% Allows the graph to be read and processed easier
grid on;

% For loop initiated to give results of temperature every minute 
for t = 1:60:duration;
    fprintf('Minute\t\t%d\n', (t-1)/60);
    fprintf('Temperature\t% .2f °C\n\n', temp_data(t));
end


% Outputs maximum, minimum and average temperature to command window
fprintf('Maximum temperature %.2f °C\n', max_temp);
fprintf('Minimum temperature %.2f °C\n', min_temp);
fprintf('Average temperature %.2f °C\n\n', avg_temp);



% Opens a text file with write permissions
fileid = fopen('capsule_temperature.txt','w');

% Prints headers to show data logging started
% Prints date as the current date in dd/mm/yyyy format
fprintf('Data Logging Initiated - %s\n', datestr(now, 'dd/mm/yyyy'));

% Prints location to 'Nottingham'
fprintf('Location - Nottingham\n\n');


% For loop initiated to save results of temperature every minute to the
% file
for t = 1:60:duration;
    fprintf(fileid, 'Minute\t\t%d\n', (t-1)/60);
    fprintf(fileid, 'Temperature\t% .2f °C\n\n', temp_data(t));
end

% Saves maximum, minimum and average temperature to the file
fprintf(fileid, 'Maximum temperature %.2f °C\n', max_temp);
fprintf(fileid, 'Minimum temperature %.2f °C\n', min_temp);
fprintf(fileid, 'Average temperature %.2f °C\n\n', avg_temp);
disp('Data Logging Terminated')

% Closes file
fclose(fileid);




%% TASK 2 - LED TEMPERATURE MONITORING DEVICE IMPLEMENTATION [25 MARKS]

clear
clc
a = arduino('/dev/cu.usbmodem11201','Uno');

temp_monitor(a);




%% TASK 3 - ALGORITHMS – TEMPERATURE PREDICTION [30 MARKS]

clear
clc 
a = arduino('/dev/cu.usbmodem11201', 'Uno')
temp_prediction(a);

     



