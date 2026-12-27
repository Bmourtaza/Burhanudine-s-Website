.PHONY: all clean

CSS_SRC = assets/styles.css
CSS_OUT = public/styles.css

all: public/index.html public/cv.html public/projets.html public/liens.html $(CSS_OUT)

public:
		mkdir public
		cp -r assets/* public/

$(CSS_OUT): $(CSS_SRC) | public
		cp $< $@

public/%.html: content/%.html layout/before.html layout/after.html $(CSS_OUT) | public
		./scripts/buildpage.sh $< > $@

clean:
		rm -r public
