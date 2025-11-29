--[[

DS LUA: A Lua library for Data Science Applications

--]]

dslua = {}


function dslua.print_df(df, start, final)

	str_to_print = string.format("%-6s","Index") .. "|"


	for i in pairs(df) do
		str_to_print = str_to_print .. string.format("%-6s", i) .."|"		
	end

	str_to_print = str_to_print .. "\n"


	if start == nil then start = 1 end
	if final == nil then nrow = #df[1] else nrow = final end

	ncol = #df

	for i=start,nrow do

		str_line = string.format("%-6d", i) .. " "

		for j=1,ncol do
			
			str_line = str_line .. string.format("%-6s", df[j][i]) .. " "
		end

		str_to_print = str_to_print .. str_line .. "\n"
		
	end

	return print(str_to_print)
	
end

function dslua.head(df)

	return dslua.print_df(df, 1, 5)

end

function dslua.tail(df)

	s = #df[1]- 5
	f = #df[1]

	return dslua.print_df(df, s, f)

end