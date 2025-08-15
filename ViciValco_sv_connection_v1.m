function [s_connect, message] = ViciValco_sv_connection_v1(port, baudrate, ID);
% function for connecting to a ViciValco selector valve via a comport

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Input:
% ports - this is the comport you want to connect to Eg: 'COM3'
% ID - (optional) this is the identity of the selector, this should automatically set to 00 but can be changed  
%
% Output:
% s_connect - the connection to the serial port
% message - confirmation of the connection
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Written by: Matthew Pratley
% Date 13/08/2025
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% no imput assumes the connection is to port 1
if nargin ==0
    port = 'COM1';
end

% no imput assumes the connection is to port 1
if nargin <=1;
    baudrate = 4800;
end


% assumes if no ID imput set the ID to blank 
if nargin <= 2
    ID = '';
end

% creates serial connection to device
s_connect = serialport(port, baudrate, "FlowControl","none", "Parity","none", "Timeout",5.0);
configureTerminator(s_connect, 'CR');

% Checks and confirms connection
% flushes valve to remove any previous data written or existing 
flush(s_connect);

% pauses for flush
pause(0.5)

% Writes to get response from valve 
writeline(s_connect, append(num2str(ID), 'AM'));

% pauses to allow for data to be written 
pause(0.5)

% counts the bytes that the valve responds with  
bytes_avail = s_connect.NumBytesAvailable;

if bytes_avail == 0;
    message = append('No response from valve please check connection or valve ID');

else
    % reads from valve
    resp = read(s_connect, bytes_avail, 'char');

    % pauses to allow a full read of the valve 
    pause(0.5)

    % connection test 

if bytes_avail == 5;
    message = append('ViciValco selector at ', port, ' connected with ID ', resp(:,1));
elseif bytes_avail == 4;
    message = append('ViciValco selector at ', port, ' connected with no ID');
end

disp(message);

end

end





