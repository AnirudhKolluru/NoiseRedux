function [cleanedData] = M2_sub2_015_26_kollurua(testNumber)
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Program Description 
% This program will be taking in a test number and returning back an array
%with data points that have been cleaned up and the noise/errors have been
%reduced
% Function Call
% M2_sub2_015_26_kollurua(testNumber)
% Input Arguments
% int testNumber;
% Output Arguments
% array cleanedData
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%% ____________________
%% INITIALIZATION
rawVals = readmatrix('sp24_cruiseAuto_experimental_data.csv'); %reads in the data
time = rawVals(:,1);
testNumber = 16;
rawTest = rawVals(:, testNumber); %gets our data from the test number that we want

%% ____________________
%% CALCULATIONS
cleanedData = rawTest; %will create our array for our clean data
[row, ~] = size(rawTest); %we use this to get the number of rows in our data
tolerance = 0.0027;%10^-1.5;%2^-5.5; %our tolerance value, we can change to get smoother or rougher data0.0027;%
averageDiff = 0; %the average difference used to calculate tolerance
count = 1; %count for the variable
errorTolerance = 2; %errorTolerance can change to change the amount of error we tolerate


for i = 2:row-1 %goes through initially to remove NAN and errors
    currentDataPoint = isnan(cleanedData(i,:)); %will get the data value
    if(currentDataPoint == 1)
        cleanedData(i,:) = cleanedData(i-1,:) + 0.2; %adds a little to the previous data value if it is nan
    end
    diff = abs(cleanedData(i,:) - cleanedData(i-1,:));
    while(diff >= errorTolerance) %for removing error
        if(cleanedData(i,:) > cleanedData(i-1,:))
            cleanedData(i,:) = cleanedData(i,:) - 0.01;
        elseif(cleanedData(i,:) < cleanedData(i-1,:))
            cleanedData(i,:) = cleanedData(i,:) + 0.01;
        end
        diff = abs(cleanedData(i,:) - cleanedData(i-1,:));
    end
end

rawTest = cleanedData; %make our raw test the cleaned data so we can actually use that to go through and iterate

while(tolerance <= averageDiff || count == 1) %a dowhile loop
    count = count + 1;
    for i = 2:row-1
        cleanedData(i,:) = (rawTest(i+1,:) + rawTest(i,:) + rawTest(i-1,:))/3; %gets the average of the value before it and after it to make its new value
        averageDiff = averageDiff + abs(cleanedData(i,:) - cleanedData(i-1,:)) / 2; %used to get our average difference of values
    end
    averageDiff = averageDiff / 5001; %the average difference of all values or SSE but with previous number
    rawTest = cleanedData;
end
cleanedData(1) = cleanedData(2);
%% ____________________
%% FORMATTED TEXT/FIGURE DISPLAYS
figure(1)
subplot(2, 1, 1)
plot(time, cleanedData, 'r');
subplot(2, 1, 2)
plot(time, cleanedData, 'r');
hold on
grid on
plot(time, rawVals(:, testNumber), 'b')
xlabel("time (s)");
ylabel("speed (m/s)");
title("test");

%% ____________________
%% RESULTS



