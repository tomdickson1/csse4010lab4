----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 17.09.2025 15:00:42
-- Design Name: 
-- Module Name: controller - Behavioral
-- Project Name: 
-- Target Devices: 
-- Tool Versions: 
-- Description: 
-- 
-- Dependencies: 
-- 
-- Revision:
-- Revision 0.01 - File Created
-- Additional Comments:
-- 
----------------------------------------------------------------------------------


library IEEE;
use IEEE.STD_LOGIC_1164.ALL;


entity controller is
    port (
        CLK : in std_logic;
        START : in std_logic := '0';
        A_EQUALS_B: in std_logic;
        A_GREATER_THAN_B: in std_logic;
        LDA : out std_logic := '0';
        LDB : out std_logic := '0';
        SEL_EXT_A : out std_logic;
        SEL_EXT_B : out std_logic;
        DONE : out std_logic := '0'
    );
end controller;

architecture Behavioral of controller is

-- Create type for FSM
type fsmState is (IDLE, PRE_LOAD, LOAD, CHECK, SUB_B_FROM_A, SUB_A_FROM_B, POST_SUB, DONE_STATE);
signal currentState : fsmState := IDLE;

begin

process(CLK)
begin
if CLK'event and CLK = '1' then
    case currentState is 
        when IDLE => 
            -- Outputs
            SEL_EXT_A <= '1';
            SEL_EXT_B <= '1';
            -- Transitions
            if START = '1' then
                currentState <= PRE_LOAD;
            end if;
    
        when PRE_LOAD => 
            -- Outputs
            LDA <= '1';
            LDB <= '1';
            -- Transitions
            currentState <= LOAD;

        when LOAD =>
            currentState <= CHECK;
    
        when CHECK => 
    
            LDA <= '0';
            LDB <= '0';
            SEL_EXT_A <= '0';
            SEL_EXT_B <= '0';
            
            if A_EQUALS_B = '1' then
                currentState <= DONE_STATE;
            elsif A_GREATER_THAN_B = '1' then
                currentState <= SUB_B_FROM_A;
            else
                currentState <= SUB_A_FROM_B;
            end if;
    
        when SUB_A_FROM_B => 
            -- Outputs
            LDB <= '1';
            -- Transitions
            currentState <= POST_SUB;

        when SUB_B_FROM_A => 
            -- Outputs
            LDA <= '1';
            -- Transitions
            currentState <= POST_SUB;

        when POST_SUB =>
            LDA <= '0';
            LDB <= '0';
            currentState <= CHECK;

        when DONE_STATE =>
            DONE <= '1';

            if START = '1' then
                currentState <= LOAD;
            end if;
    end case;
end if;
end process;

end Behavioral;
