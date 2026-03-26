function temp_monitor(a)
% the function temp_monitor continuously monitors temperature from the
% Arduino.
% The function reads the voltage from the analog pin A0, converts it into
% temperature in Celsius, and then plots it on a graph that updates in real
% time.
% It also controls three LEDs connected to digital pins on the Arduino
% (D10, D11 and D12) based on whether the temperature is within the 18-24
% degrees range. 
% If its below 18 degrees, the yellow LED will flash, and if its above 24
% degrees, the red LED will flash.

time_array = [];
temp_array = [];


t=1;
temp_prev = 0;

while 1 
    voltage = readVoltage(a,'A0');
    volt_mV = voltage * 1000;

    temperature = (volt_mV - 500) / 10;

    temp_array = [temp_array,temperature];
    time_array = [time_array, t];

    plot(time_array, temp_array);
    xlabel('Time (s)');
    ylabel('Temperature (°C)');
    drawnow;

    if t == 60
        exportgraphics(gcf, 'live_temp_graph.png');
    end

    if temperature >= 18 && temperature <= 24
        writeDigitalPin(a,'D11',1);
        writeDigitalPin(a,'D10',0);
        writeDigitalPin(a,'D12',0);
        pause(1);

    elseif temperature < 18
        writeDigitalPin(a,'D11',0);
        writeDigitalPin(a,'D12',0);
        writeDigitalPin(a,'D10',1);
        pause(0.5);
        writeDigitalPin(a,'D10',1);
        pause(0.5);

    else
        writeDigitalPin(a,'D10',0);
        writeDigitalPin(a,'D11',0);

        writeDigitalPin(a,'D12',1);
        pause(0.25);
        writeDigitalPin(a,'D12',0);
        pause(0.25);
        writeDigitalPin(a,'D12',1);
        pause(0.25);
        writeDigitalPin(a,'D12',0);
        pause(0.25);
    end
    t = t + 1;
end
end
