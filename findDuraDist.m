%% findDuraDist
%Copyright (c) 2026 Trevor S. Smith [@TrevorShawnSmith]
%    This function is part of TS_Functions and is licensed under the MIT License.
%    (See the LICENSE file in the root repository for full terms.)
%
% Find Distributions of Durations of X(t) > thresh; 
% Can be used as a step for parsing optimal edges or determining the
% distribution of the data at various levels. 
%
% find edges in datasets of X(t) > thresh, glom, calculate 
%
% INPUTS
% - Xt - some time series/ continuous data
% - thresh - a defined threshold for evaluating Xt > Thresh
% - sortOn - [0/1] whether to rank-sort outputs; 
% OUTPUTS
% - duraDist - Distribution of durations > threshold. 
% - stepOn - left bounds of x > thresh
% - stepOff - right bounds of x > thresh; 

% Trevor 

function [duraDist, stepOn, stepOff] = findDuraDist(Xt, thresh, sortOn)
% Find and collect regions of Xt greater than thresh, find the onsets and
% offsets of Xt > thresh, and the duration between onsets and offsets;
% return the distribution of durations

if ~exist('sortOn', 'var')
    sortOn = 0; 
end

logXt = (Xt>thresh); 
stepOn = find([0 diff(logXt)] > 0); 
stepOff = find([0 diff(logXt)] < 0); 
if Xt(1) > thresh 
    stepOn = [1 stepOn]; 
end
if Xt(end) > thresh 
    stepOff = [stepOff length(Xt)]; 
end

%{
if length(stepOn) ~= length(stepOff)
    if length(stepOff) > length(stepOn)
        if stepOff(1) < stepOn(1)
            stepOn = [1 stepOn]; 
        end
    elseif length(stepOn) > length(stepOff)
        if stepOn(end) > stepOff(end)
            stepOff = [stepOff length(Xt)]; 
        end
    end
end
%}
    
duraDist = stepOff-stepOn; 

% -- Resort by magnitude
if sortOn == 1
    [duraDist, ddidx] = sort(duraDist); 
    stepOn = stepOn(ddidx); 
    stepOff= stepOff(ddidx); 
end

if nargout == 1
    stepOn = []; 
    stepOff =[]; 
elseif nargout ==2
    stepOff = []; 
end
    
end