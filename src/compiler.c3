module challenger;
import std::io;

fn bool compile(Path p) {
        PathList challenge = path::ls(mem, p, no_symlinks: true)!!;
        defer {
                foreach(&path: challenge) {
                        path.free();
                }
                challenge.free();
        }
        Path configPath = path::new(mem, "config.cml")!!;
        defer configPath.free();
        bool founded = false;
        foreach(path: challenge) {
                if(path == configPath) founded = true;
        }
        if(!founded) {
                io::printfn("[ERROR] => unable to find config file in directory %s", p.str_view());
                io::printn ("[INFO] => the config file might be a symlink, which are not seen by the program");
                return false;
        }
        Path buildPath = path::new(mem, "src/build.sh")!!;
        defer buildPath.free();
        founded = false;
        foreach(path: challenge) {
                if(path == configPath) founded = true;
        }
        if(!founded) {
                io::printfn("[ERROR] => unable to find config file in directory %s", p.str_view());
                io::printn ("[INFO] => the config file might be a symlink, which are not seen by the program");
                return false;
        }

        Config cfg = parseConfig(configPath.str_view());
        defer cfg.sfree();
        foreach(chall: cfg) {
                if(!chall.check()) return false;
                io::printfn("[INFO] => checked challenge %s", chall.title);
        }
        return true;
}
