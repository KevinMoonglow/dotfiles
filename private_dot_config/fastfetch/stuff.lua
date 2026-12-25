function os_icon(args)
	if os_id == "nixos" then
		return " "
	elseif os_id == "gentoo" then
		return " "
	elseif os_id == "artix" then
		return " "
	elseif os_id == "cachyos" then
		return " "
	elseif os_like == "arch" then
		return " "
	elseif os_sys == "linux" then
		return " "
	else
		return os_id
		--return " "
	end
end
function os_name(args)
	if args.id == "nixos" then
		return string.format("%s %s (%s)", args.prettyName, args.versionId, args.codename)
	elseif args.id == "gentoo" then
		return args.prettyName
	elseif args.id == "artix" then
		return args.prettyName
	elseif args.id == "cachyos" then
		return args.prettyName
	else
		return string.format("%s (%s)", args.prettyName, args.idLike)
	end
end
