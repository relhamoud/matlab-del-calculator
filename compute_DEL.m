function DEL = compute_DEL(signal, wohler_exponent, duration)
%   COMPUTE_DEL Compute short-term Damage Equivalent Load (DEL)
%   Computes the short-term Damage Equivalent Load (DEL) using
%   rainflow cycle counting, following the formulation commonly
%   used in fatigue analysis tools such as MLife.
%
%   Inputs
%   ------
%   signal           : Time series vector (load, stress, or moment)
%   wohler_exponent   : Wohler exponent (m) from the S-N curve
%   duration         : Simulation duration in seconds
%
%   Output
%   ------
%   DEL              : Short-term Damage Equivalent Load
%
%   Formula
%   -------
%       DEL = ( sum(n_i * S_i^m) / duration )^(1/m)
%
%       where:
%           n_i = cycle counts
%           S_i = load/stress ranges
%           m   = Wohler exponent
%
%   Example
%   -------
%       DEL = compute_DEL(loadSignal, 4, 600);
%
%   Author
%   ------
%   Riad EL HAMOUD
%

% Input validation
if ~isvector(signal)
    error("Signal must be a vector.");
end

if duration <= 0
   error("Duration must be positive.");
end

if wohler_exponent <= 0
   error("Wohler exponent must be positive.");
end

[c,hist,edges,rmm,idx]=rainflow(signal);

% Optional: convert rainflow output to table for inspection.

% T=array2table(c,'VariableNames',{'Count','Range','Mean','Start','End'});

numb_cycles=c(:,1);

load_range=c(:,2);

% stress_mean=c(:,3);
% stress_mean=mean(stress);

DEL=(sum(numb_cycles.*(load_range).^wohler_exponent)./duration).^(1/wohler_exponent);

end



