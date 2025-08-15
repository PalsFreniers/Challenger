import std::io;
import utils;
import challenger;

fn int usage(String program, int code = 1, String msg = "") {
	io::printfn("USAGE: %s <DIRNAME>", program);
	if(msg.len > 0) io::printfn("[ERROR] => %s", msg);
	return code;
}

fn int main(String[] args)
{
	String program = args.shift();
	if(args.len == 0) unreachable("TODO: shell code empty args");
	if(args.len > 1) return usage(program, msg: "too much arguments");
	String dir = args.shift();
	Path p = path::new(mem, dir)!!;
	defer p.free();
	if(!path::is_dir(p)) return usage(program, msg: "unable to find directory");
	if(!challenger::compile(p)) return 1;
	return 0;
}
