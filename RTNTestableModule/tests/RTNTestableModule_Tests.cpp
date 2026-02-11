#include "RTNTestableModule.h"
#include <TurboModuleTesting.h>
#include <gtest/gtest.h>

class RTNTestableModule_Tests : public ::testing::Test {
protected:
    void SetUp() override
    {
        facebook::react::registerCxxModuleToGlobalModuleMap(
            "RTNTestableModule", [&](std::shared_ptr<facebook::react::CallInvoker> jsInvoker) {
                return std::make_shared<facebook::react::RTNTestableModule>(std::move(jsInvoker));
            });

        _env = std::make_unique<TurboModuleTestingEnvironment>();
    }

    void TearDown() override
    {
        _env = nullptr;
    }

    std::unique_ptr<TurboModuleTestingEnvironment> _env;
};

TEST_F(RTNTestableModule_Tests, SampleTest)
{
    EXPECT_EQ(1 + 1, 2);
}

TEST_F(RTNTestableModule_Tests, testHasTurboModuleEnv)
{
    facebook::jsi::Value result = _env->evaluateJavascript(
        "typeof globalThis.__turboModuleProxy !== 'undefined' ? true : false;");
    EXPECT_TRUE(result.asBool());
}

TEST_F(RTNTestableModule_Tests, testCallingTurboModule)
{
    facebook::jsi::Value result = _env->evaluateJavascript(
        "globalThis.__turboModuleProxy('RTNTestableModule').concat([1,2,3,4], '-')");
    std::string concatResult = result.asString(_env->rt()).utf8(_env->rt());
    EXPECT_EQ(concatResult, "1-2-3-4");
}
