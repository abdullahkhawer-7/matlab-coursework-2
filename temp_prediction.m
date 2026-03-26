function temp_prediction(a)

t = 1 
temp_prev = 0
while 1 
    voltage = readVoltage(a,'A0');
    volt_mV = voltage * 1000;
    temp_current = (volt_mV - 500) / 10;

    if t > 1
        rate_sec = temp_current - temp_prev;
        rate_min = rate_sec * 60;
        temp_predict = temp_current + (rate_sec * 300);

        fprintf('Current Temperature: %.2f °C\n', temp_current);
        fprintf('Rate: %.4f °C/s\n', rate_sec);
        fprintf('Rate: %.2f °C/min\n', rate_min);
        fprintf('Predicted temperature in 5 min: %.2f °C\n\n', temp_predict);

        if rate_min > 4
             writeDigitalPin(a,'D12',1);
             writeDigitalPin(a,'D11',0);
             writeDigitalPin(a,'D10',0);

        elseif rate_min < -4
            writeDigitalPin(a,'D10',1);
            writeDigitalPin(a,'D11',0);
            writeDigitalPin(a,'D12',0);
            
        else 
            if temp_current >= 18 && temp_current <= 24
                writeDigitalPin(a,'D11',0);
                writeDigitalPin(a,'D10',0);
                writeDigitalPin(a,'D12',0);
            else
                writeDigitalPin(a,'D11',0);
                writeDigitalPin(a,'D10',0);
                writeDigitalPin(a,'D12',0);
            end
        end
    end
    temp_prev = temp_current;
    t = t + 1;
    pause(1);
end
end


