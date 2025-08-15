module utils;

macro String[].shift(&self) {
        if(self.len == 0) return "";
        String ret = (*self)[0];
        *self = (*self)[1..];
        return ret;
}
