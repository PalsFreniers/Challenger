module challenger;
import std::collections::list;

struct Tester {
        String name;
        String inputDriver;
        String outputDriver;
        String functionName;
}

fn void Tester.free(&self) {
        mem::free(self.name);
        mem::free(self.inputDriver);
        mem::free(self.outputDriver);
        mem::free(self.functionName);
}

alias TesterList = List{ Tester };

struct Challenge {
        String title;
        TesterList testers;
        Tester checker;
}

fn bool Challenge.check(&self) {
        return true;
}

fn void Challenge.free(&self) {
        mem::free(self.title);
        foreach(tester: self.testers) {
                tester.free();
        }
        self.checker.free();
}

alias Config = List{ Challenge };

fn void Config.sfree(&self) {
        foreach(chall: self) {
                chall.free();
        }
        self.free();
}

fn Config parseConfig(String path) {
        Config c;
        return c;
}
