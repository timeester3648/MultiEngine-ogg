void main(MultiBuild::Workspace& workspace) {
	auto project = workspace.create_project(".");
	auto properties = project.properties();

	project.name("ogg");
	properties.binary_object_kind(MultiBuild::BinaryObjectKind::eStaticLib);
	project.license("./COPYING");

	project.include_own_required_includes(true);
	project.add_required_project_include({
		"./include"
	});

	properties.files({
		"./include/**.h",
		"./src/*.h",
		"./src/*.c"
	});

	{
		MultiBuild::ScopedFilter _(project, "project.compiler:VisualCpp");
		properties.disable_warnings({ "4244", "4267" });
	}
}